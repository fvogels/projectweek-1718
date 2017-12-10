/**
 * Adds a rank field.
 * 
 * @param xs Sorted array of objects to be ranked.
 * @param sameRank Returns true if two objects should share a rank.
 */
export function rank(xs : any[], sameRank : (x : any, y : any) => boolean) : void
{
    if ( xs.length !== 0 )
    {
        let rank = 1;
        xs[0].rank = 1;

        for ( let i = 1; i < xs.length; ++i )
        {
            if ( !sameRank(xs[i-1], xs[i]) )
            {
                rank = i + 1;
            }

            xs[i].rank = rank;
        }
    }
}
