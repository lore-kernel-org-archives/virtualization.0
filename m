Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798682635;
	b=XjmPvJqFg0wujS+4U5YpLx5gh66+H8YWGCIPrzvxy5Jr8p24OUSpMQzJbpl7d8j6nF8K
	 tT1/2d+Sd8qzpJTwUzt80n4ueGC+UuMBiwU2QFzBZg2q7McuHLFCRso0CUQN2x5vm/puj
	 LFj8hL2Bt/fuahBiUMPwrSsJPSdZDtP7EEOpYcss+k6T2hmOov9nDDY8NNaTCqWXncbKl
	 D+9vE9UyUZ22HK4jfVX+/2TbQB4ltP4YemoY4Gd7Fhpzhl4PEnr9oaNHs7r1PK+V0IG03
	 mV8MjG/lzSOXfkqOUGI2BciUD0iPBGZhVg9C8ttV9G4qVz8RKlV3MG56XSd1HvH9wvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798682635;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=dmohTWPLlfHE+7vDICzNVlxd1mS0GUgrhZu6XpRqVp4=;
	b=GI6X8KjhZ4sEupNNE4uZnBrne1GDZsGuOtl7u75KoNEQvseQFS6tPx/G+6JwrynAUHjN
	 p1gA7Z1sqPOi/7nyMiYyAHRs8KOh9FUmBF1EEW4/N3eXgs3g214OrxT5tSuKbCKY2t/Cj
	 bjJzaQCq29Wi65aBVRgV/ultBx91n6RHP/G0Iet50w4DIMT7R77YpWvBjBlIKTojadqqs
	 ht6Ht8fsS4ieAtdkqoeFZbiJo8Kf9bXTgXIY51dJ5mddpjMapzG5MjfwURnHKHF/g53Na
	 K33Z9LqUHC4oCgKWY5iHX38dCU1ea3kwwojVEW1XDNjyLVYiNBPFtgm0V6hN8y3jYmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=ozYxXVOv;
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A4C7606A31F
	for <virtualization@lists.linux.dev>; Thu, 31 Dec 2026 02:03:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A4C7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=ozYxXVOv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=dm
	ohTWPLlfHE+7vDICzNVlxd1mS0GUgrhZu6XpRqVp4=; b=ozYxXVOvgN+DgynGex
	P5ixF36ifrpRpPWhn87PR90JiC+M3FI0MI+KMdf+d4OntcAowQ4weQIsTjRuC130
	AiNtYhawC2KArmehLmuVPaDh1DrisOmrzJ9K/i8eKiLbTXZyIWJa+bOQ88SQFxfw
	wn0h1/M3c7bUHsbqMiGe62Pyc=
Received: from shaos-yushu.wingtecher.com (unknown [])
	by gzsmtp3 (Coremail) with SMTP id PigvCgAncDPztzVrzLB8PA--.9319S2;
	Thu, 31 Dec 2026 10:03:32 +0800 (CST)
From: Shawn Shao <shawnq1@163.com>
To: amit@kernel.org
Cc: arnd@arndb.de,
	gregkh@linuxfoundation.org,
	virtualization@lists.linux.dev
Subject: [PATCH] virtio_console: bound port name copy to received bytes
Date: Thu, 31 Dec 2026 02:03:31 +0000
Message-Id: <20261231020331.1225602-1-shawnq1@163.com>
X-Mailer: git-send-email 2.25.1
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:PigvCgAncDPztzVrzLB8PA--.9319S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7ur4DWF4rCF1Dur1kJw4kCrg_yoW8Kw18pF
	WqyFnIyFZrJF43Xa4kAr1DWw4fZws2kF13taykX3sY93WagFn7ta4jva4rWayUAry0yryY
	yFWktw4IkFnrAr7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jbVyxUUUUU=
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbCzxRTYWs1t-RJpwAA3a

VIRTIO_CONSOLE_PORT_NAME is followed by the UTF-8 name without a NUL
terminator (Virtio 1.4, 5.3.6.2). When a name fills the page-sized
control buffer, handle_control_message() adds one to the received payload
length and passes that value to strscpy(). Since the payload is not
terminated, strscpy() reads one byte past the allocation.

Reject control messages shorter than the control header before subtracting
its size, then duplicate exactly the received name bytes with kmemdup_nul().
This gives the stored name its terminator without reading beyond the
received payload.

Fixes: c7109c72ab92 ("virtio_console: Use strscpy() to instead of strncpy()")
Signed-off-by: Shawn Shao <shawnq1@163.com>
---
Tested: x86_64 KASAN `make O=/tmp/virtio-console-fixed-build-20261227 -j8 bzImage`; QEMU 4.2.1 with a 4088-byte port name. The baseline reports a one-byte slab overread; the patched kernel boots and powers off without a KASAN report.
Reproduction: https://gist.github.com/shaos26/00cbc820cd7d5002efff63f3e5410aeb

 drivers/char/virtio_console.c | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/drivers/char/virtio_console.c b/drivers/char/virtio_console.c
index 69046ae583ba..439a5c002b62 100644
--- a/drivers/char/virtio_console.c
+++ b/drivers/char/virtio_console.c
@@ -1586,6 +1586,9 @@ static void handle_control_message(struct virtio_device *vdev,
 	size_t name_size;
 	int err;
 
+	if (buf->offset > buf->len || buf->len - buf->offset < sizeof(*cpkt))
+		return;
+
 	cpkt = (struct virtio_console_control *)(buf->buf + buf->offset);
 
 	port = find_port_by_id(portdev, virtio32_to_cpu(vdev, cpkt->id));
@@ -1683,16 +1686,15 @@ static void handle_control_message(struct virtio_device *vdev,
 		 * Skip the size of the header and the cpkt to get the size
 		 * of the name that was sent
 		 */
-		name_size = buf->len - buf->offset - sizeof(*cpkt) + 1;
+		name_size = buf->len - buf->offset - sizeof(*cpkt);
 
-		port->name = kmalloc(name_size, GFP_KERNEL);
+		port->name = kmemdup_nul(buf->buf + buf->offset + sizeof(*cpkt),
+					 name_size, GFP_KERNEL);
 		if (!port->name) {
 			dev_err(port->dev,
 				"Not enough space to store port name\n");
 			break;
 		}
-		strscpy(port->name, buf->buf + buf->offset + sizeof(*cpkt),
-			name_size);
 
 		/*
 		 * Since we only have one sysfs attribute, 'name',

