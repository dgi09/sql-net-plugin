using System.Text.Json;
using Microsoft.Extensions.DependencyInjection;
using Project.Data;

var cs = "Host=localhost;Port=5434;Database=sqlc_test;Username=postgres;Password=postgres";

IServiceCollection services = new ServiceCollection();
services.AddDb(cs);

IServiceProvider provider = services.BuildServiceProvider();

var db = provider.GetRequiredService<Db>();
var query = new Query(db);
await query.UpdateBooksPublishedNow([new Query.UpdateBooksPublishedNowBatchItem(1), new Query.UpdateBooksPublishedNowBatchItem(3)]);
var books = await query.ListBooks();
Console.WriteLine(JsonSerializer.Serialize(books));
