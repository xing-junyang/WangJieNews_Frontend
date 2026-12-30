import { NewsDataSource, newsItemKey } from '../view/NewsDataSource';
import { ListStyle } from '../common/constants/IndexConstants';
import { NewsItem } from '../entryability/EntryAbility'
import { NewsItemComponent } from '../view/NewsItemComponent';
import { common } from '@kit.AbilityKit';
import DataBaseHelper from '../entryability/DataBaseHelper';
import { NoResource } from '../view/NoResourceComponent';

@Component
struct MyLikesPage {
    private newsData: NewsDataSource = new NewsDataSource();
    @State hasNews: boolean = false;
    private context = getContext(this) as common.UIAbilityContext;
    dbh = new DataBaseHelper(this.context)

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
        .onAppear(()=>{
            this.aboutToAppear()
        })
    }

    aboutToAppear() {
        this.dbh.createDataBase().then(() => {
            this.dbh.getCollectionFromDB("LIKES").then((res)=>{
                this.newsData.reload(res);
                this.hasNews = res.length > 0;
            })
        })
    }

}


export { MyLikesPage }
