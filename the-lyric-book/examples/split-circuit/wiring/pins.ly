package circuit
import common

func Pin.connect(self, source: Net) {
    // Change the source without moving the pin on its gate.
    self.net.parent!.loads.remove(self)
    source.loads.append(self)
}
