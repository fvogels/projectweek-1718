export interface IValidator
{
    validate(s : string) : boolean;
}

class FunctionValidator implements IValidator
{
    constructor(private _predicate : (str : string) => boolean)
    {
        // NOP
    }

    validate(s : string) : boolean
    {
        return this._predicate(s);
    }
}

namespace Factories
{
    export function text(options : { regex : RegExp | string } ) : IValidator
    {
        const r = options.regex;

        if ( !(r instanceof RegExp) )
        {
            return text( { regex: new RegExp(r) } );
        }
        else
        {
            return new FunctionValidator(s => r.exec(s) !== null);
        }
    }

    export function regex(options : { maxSize : number } ) : IValidator
    {
        const { maxSize } = options;

        return new FunctionValidator(s => {
            try
            {
                // Try creating a regex
                new RegExp(s);

                return 0 < s.length && s.length <= maxSize;
            }
            catch ( e )
            {
                return false;
            }
        } );
    }

    export function length(options : { minimum? : number, maximum? : number } ) : IValidator
    {
        const infinity = 1.0 / 0.0;
        const minimum = options.minimum || 0;
        const maximum = options.maximum || infinity;

        return new FunctionValidator(s => minimum <= s.length && s.length <= maximum);
    }

    export function all(options : { validators : IValidator[] }) : IValidator
    {
        const { validators } = options;

        return new FunctionValidator( s => {
            return validators.every( validator => validator.validate(s) );
        });
    }
}

export function parse(s : { type : string, options : any }) : IValidator
{
    const { type, options } = s;
    const factory : ((options : any) => IValidator) = (<any>Factories)[type];

    if ( !factory )
    {
        throw `Error: Unknown {s.type} input validator`;
    }
    
    const validator = factory(options);

    return validator;
}
