Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=132.226.202.154
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798485012;
	b=N3YhRYLxWZud69DVUb7YqZCOTQz0oOJUUJJ/rG5RyfADLCowPa1il8sdNfuRoPeHWEuo
	 6eXEnvTWYJkLjU5hW060qhZjHtS/xkBN0/iiBkuoUwKqgsHp3rZERR/qkP5Ovx8UhisOn
	 AiRqOaCquZNwmzQ7pjRaJchEKoJ9zefR4qKdefwVKSpCLx6EOxEhTd7bIZggJdcTZi6d7
	 KqynmMVS36xS4KZ+wNQ1SjGFOLk2HFO39cDW5cKT+f53KkPT3xowgvqV0HPQpMZGp9zea
	 jU3oydOrGFPptYJo1UAfN1g2QstKb4hiknoulST6Raxi6MkZdAXn7IxjsQV+t690Ysw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798485012;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=2Uj6jtGcyGCNg9W2/C2hbIanAuLPIG6p1I7Bv3CeISg=;
	b=D0/6ZzlN5zKt25V2DI7lrm/DRa1Kb19K42uNG9kLpA9aNEwhNduaA/GVLqZeuiQpshMt
	 Xow2JOcSS8Yv4eQQm2sC0am1y09/mKB97+/sNjN6fIyfYWgZW31NGUPWTAhQuSOOve3lz
	 VMc5vOMCngKkrPpxobPxg8J1B7MVVUzfhRyzzIigRaduP7aQYVyqZ4S5KdXrNZ8g4oOnY
	 FDdBfOEiPbnxXeJoxZmka4dZZm3HZAASJnL8QLhlidZFD0BNeHCU8NETWZ9iIEEXUmDYa
	 GjRUAjpdd6STQl76lMnG9M4aF5Uyz9Nkg9WtDlvep0ddBsxHfFvyfRL2+7mm/yDtdBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ncti-gba.cn;
	spf=pass smtp.mailfrom=ncti-gba.cn;
	arc=none smtp.remote-ip=132.226.202.154
Received: from fraori-sdnproxy-3.icoremail.net (fraori-sdnproxy-3.icoremail.net [132.226.202.154])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1893D606A689
	for <virtualization@lists.linux.dev>; Mon, 28 Dec 2026 19:10:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1893D606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ncti-gba.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ncti-gba.cn
Received: from kevin-virtual-machine.localdomain (unknown [120.230.113.226])
	by ud-1 (Coremail) with UTF8SMTPA id MgGowEB2fxMGtDJrT90yAA--.60843S2;
	Tue, 29 Dec 2026 03:10:05 +0800 (CST)
From: zengwenzheng <zengwenzheng@ncti-gba.cn>
To: mst@redhat.com,
	jasowangio@gmail.com,
	eperezma@redhat.com
Cc: xuanzhuo@linux.alibaba.com,
	virtualization@lists.linux.dev
Subject: [PATCH] tools/virtio: Reject oversized rings in the split ring benchmarks
Date: Tue, 29 Dec 2026 03:09:55 +0800
Message-Id: <20261228190955.1733229-1-zengwenzheng@ncti-gba.cn>
X-Mailer: git-send-email 2.34.1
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
X-CM-TRANSID:MgGowEB2fxMGtDJrT90yAA--.60843S2
X-Coremail-Antispam: 1UD129KBjvJXoW7Cr1UZryfCFW7Kr4rJry3CFg_yoW8XF1UpF
	Wakr9Iyw18ZryxG3Zaka4agFy8WFs7ua1xWFy8Xw1UurnxZ3Z2qr17KrWSgrW7ArWkXryF
	yr97WFy8tryDuaUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUvFb7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26r1j6r4UM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Jr0_JF4l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Jr0_Gr1l84ACjcxK6I8E87Iv67AKxVW8JVWxJwA2z4x0Y4vEx4
	A2jsIEc7CjxVAFwI0_Gr0_Gr1UM2AIxVAIcxkEcVAq07x20xvEncxIr21l5I8CrVACY4xI
	64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1j6r18McIj6I8E87Iv67AKxVWUJVW8Jw
	Am72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41lc7CjxVAaw2AFwI0_JF0_Jw1l
	c2xSY4AK67AK6rWl42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxV
	Aqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r12
	6r1DMIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6x
	kF7I0E14v26r1j6r4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AK
	xVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r4j6r4UJbIYCTnIWIevJa73UjIFyTuYvj
	xUkq-5UUUUU
X-CM-SenderInfo: 52hqw4xhq2xvtqj60ulwlnwufdof0/1tbiAwMRAmsyEOwXJAAGsD

The ringtest option parser accepts 65536 as a power of two, but
assigning it to guest.num_free truncates the free descriptor count
to zero.  add_inbuf() then fails before posting the first buffer.
For example, the following command spins even for a single buffer:

  ./virtio_ring_0_9 --ring-size 65536 --run-cycles 1

Reject sizes above 32768, the largest power of two that fits in
the 16-bit counter.  Check in alloc_ring() so the limit applies
only to the three benchmarks sharing this implementation.  The
polling variant also needs bit 15 to distinguish ring wraps.

OpenAI Codex identified the issue and assisted with the patch,
commit message and tests.

Signed-off-by: zengwenzheng <zengwenzheng@ncti-gba.cn>
---
 tools/virtio/ringtest/virtio_ring_0_9.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/tools/virtio/ringtest/virtio_ring_0_9.c b/tools/virtio/ringtest/virtio_ring_0_9.c
index 13a035a390..b051661221 100644
--- a/tools/virtio/ringtest/virtio_ring_0_9.c
+++ b/tools/virtio/ringtest/virtio_ring_0_9.c
@@ -67,6 +67,12 @@ void alloc_ring(void)
 	int i;
 	void *p;
 
+	/* guest.num_free is 16 bits and ring_size is a power of two. */
+	if (ring_size > 32768) {
+		fprintf(stderr, "Ring size must not exceed 32768\n");
+		exit(2);
+	}
+
 	ret = posix_memalign(&p, 0x1000, vring_size(ring_size, 0x1000));
 	if (ret) {
 		perror("Unable to allocate ring buffer.\n");

base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
-- 
2.34.1

