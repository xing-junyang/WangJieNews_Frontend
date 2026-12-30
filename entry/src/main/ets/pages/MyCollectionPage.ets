import { NewsDataSource, newsItemKey } from '../view/NewsDataSource';
import { ListStyle } from '../common/constants/IndexConstants';
import DataBaseHelper from '../entryability/DataBaseHelper';
import { NewsItem } from '../entryability/EntryAbility'
import { NewsItemComponent } from '../view/NewsItemComponent';
import { common } from '@kit.AbilityKit';
import { NoResource } from '../view/NoResourceComponent';

@Component
struct MyCollectionPage {
    private newsData: NewsDataSource = new NewsDataSource();
    @State hasNews: boolean = false;
    private context = getContext(this) as common.UIAbilityContext;

    build() {
        List() {
            if (this.hasNews) {
                LazyForEach(this.newsData, (item: NewsItem) => {
                    NewsItemComponent({ item: item })
                        .margin({ top: ListStyle.LIST_ITEM_MARGIN_TOP })
                }, newsItemKey);
            }else{
                NoResource()
            }
        }
        .width(ListStyle.LIST_WIDTH)
        .height(ListStyle.LIST_HEIGHT)
        .alignSelf(ItemAlign.Center)
        .alignListItem(ListItemAlign.Center)
    }

    aboutToAppear() {
        let dbh = new DataBaseHelper(this.context)
        dbh.createDataBase().then(() => {
            dbh.getCollectionFromDB("STARRED").then((res)=>{
                this.newsData.reload(res);
                this.hasNews = res.length > 0;
            })
        })
    }
}


export { MyCollectionPage }
