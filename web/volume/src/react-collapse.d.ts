declare module 'react-collapse'
{
    interface IProps
    {
        isOpened : boolean;
        hasNestedCollapse? : boolean;
        fixedHeight? : number;
        springConfig? : any;
        forceInitialAnimation? : boolean;
        theme? : any;
        onRest? : () => void;
        onMeasure? : (dimensions : any) => void;
    }

    export class Collapse extends React.Component<IProps, any>
    {

    }
}