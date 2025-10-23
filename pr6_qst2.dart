class H {
int id;
String n;
double p;

H(this.id, this.n, this.p);
}

void main() {
H h1 = H(1, 'Sunset Villa', 500000.0);
H h2 = H(2, 'Ocean View', 750000.0);
H h3 = H(3, 'Mountain Retreat', 600000.0);

List<H> hs = [h1, h2, h3];

for (var h in hs) {
print('ID: ${h.id}, Name: ${h.n}, Price: ${h.p}');
}
}
