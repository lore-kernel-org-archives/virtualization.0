Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=132.226.202.154
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798488332;
	b=oek0mW5Jlv0dCfvdf4tbsEjPoi5E0eKpfiouh5mrpzDtGTVSqoVXRGvaIvf1h9z1BO1U
	 Dayzcd1fw7J1yxh8w58eKbSrmc1q+eFqn1pm7Sc0qjODze0UeZ/zSteaks8WQ9nHVyqWc
	 qH4howkjULDFQW2FA4ElCE0t3tbVIFrz95TYzPXSEtdTL+c/yhFmupHslcaxM5TDWF9LX
	 PUmBvy/2IQdpyPmTS6p1qK87KPt44IYg+ptcTtkmgibUKRY2Y76sud+op7DxkIrovHHWJ
	 1ghrG0CM4EfZO09iHAsTWldR5DhBw2qWJRCIZRmPnqTIULuvJcMmNF//YFTHAeXi52Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798488332;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=Ydu0LFi2XNU2AjACV1Ol1LLPT6X5F4ZpRgWVL6jtdrQ=;
	b=1j9ecge9PSpP6G7YFlXIRYLJ/lAqTZ4tbLRzB//IU2jyusBIu46W/83ThL7xBfJYfUyD
	 QzHMe2LAfFkAnjvEW0aFXtuORFm8TRx3HXfzdWLu3tauJETpDvARrbrO3A26k4mwTbH1e
	 sQcH+SwEOYaXoBILvpeZ1lEdleH8OXQ7g04cy7+IhN0QyLU9RfQyLgvCITonoHKAVVzj7
	 QNTxDX8FQ0fRmm2rXPwz969iSyA0fENY3oN7ojyv9AczvHG0JoIEESEz11U1K89xfo26e
	 YV07+xBhjlEqWgNTCs/LHKQWKN+b80xhoaFxmDm/1plLpVHYs0gM1QK1jSm2t5vqAHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ncti-gba.cn;
	spf=pass smtp.mailfrom=ncti-gba.cn;
	arc=none smtp.remote-ip=132.226.202.154
Received: from fraori-sdnproxy-3.icoremail.net (fraori-sdnproxy-3.icoremail.net [132.226.202.154])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 68D23606A31F
	for <virtualization@lists.linux.dev>; Mon, 28 Dec 2026 20:05:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68D23606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ncti-gba.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ncti-gba.cn
Received: from kevin-virtual-machine.localdomain (unknown [120.230.113.226])
	by ud-1 (Coremail) with UTF8SMTPA id MgGowEAGjxj9wDJrUfoyAA--.61047S2;
	Tue, 29 Dec 2026 04:05:24 +0800 (CST)
From: zengwenzheng <zengwenzheng@ncti-gba.cn>
To: mst@redhat.com,
	jasowangio@gmail.com,
	eperezma@redhat.com
Cc: xuanzhuo@linux.alibaba.com,
	virtualization@lists.linux.dev,
	pawel.moll@arm.com,
	rusty@rustcorp.com.au
Subject: [PATCH] virtio-mmio: Preserve the next device ID on parameter parse errors
Date: Tue, 29 Dec 2026 04:05:14 +0800
Message-Id: <20261228200514.1756543-1-zengwenzheng@ncti-gba.cn>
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
X-CM-TRANSID:MgGowEAGjxj9wDJrUfoyAA--.61047S2
X-Coremail-Antispam: 1UD129KBjvJXoW7ZFWDuryfJrW8CFy8tw48tFb_yoW8uFW3pr
	WUW3s0yws5JryxGasYyF4rWFy5uwnxAa1SyrWFqryxuFnIyFyxJFWfJryUJ3W3Cr1ru3Wr
	JFyIgr4DGFy7uaUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUvFb7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Jr0_JF4l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Jr0_Gr1l84ACjcxK6I8E87Iv67AKxVW8JVWxJwA2z4x0Y4vEx4
	A2jsIEc7CjxVAFwI0_Gr0_Gr1UM2AIxVAIcxkEcVAq07x20xvEncxIr21l5I8CrVACY4xI
	64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1j6r18McIj6I8E87Iv67AKxVWUJVW8Jw
	Am72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41lc7CjxVAaw2AFwI0_JF0_Jw1l
	c2xSY4AK67AK6F1l42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxV
	Aqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r12
	6r1DMIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6x
	kF7I0E14v26r1j6r4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AK
	xVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r4j6r4UJbIYCTnIWIevJa73UjIFyTuYvj
	xUk2-eDUUUU
X-CM-SenderInfo: 52hqw4xhq2xvtqj60ulwlnwufdof0/1tbiAwMRAmsyEOwXJAAIsN

vm_cmdline_set() passes the address of vm_cmdline_id to sscanf().
If an explicit ID is followed by junk or the IRQ is zero, the
parameter is rejected but the ID has already changed.  The next
device without an explicit ID can then reuse an existing ID.

For example, booting with these parameters causes a duplicate
sysfs name and prevents the last platform device from registering:

  virtio_mmio.device=4K@0xd0000000:5:7
  virtio_mmio.device=4K@0xd0001000:6:7bad
  virtio_mmio.device=4K@0xd0002000:7

Parse the optional ID into a local variable and update vm_cmdline_id
only after validating the entire parameter.  The last device then
gets ID 8 as it would if the invalid parameter were omitted.

OpenAI Codex identified the issue, drafted the patch and commit
message, and tested platform device registration in QEMU.

Fixes: 81a054ce0b46 ("virtio-mmio: Devices parameter parsing")
Signed-off-by: zengwenzheng <zengwenzheng@ncti-gba.cn>
---
 drivers/virtio/virtio_mmio.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/virtio/virtio_mmio.c b/drivers/virtio/virtio_mmio.c
index c403a02500..151b32bee8 100644
--- a/drivers/virtio/virtio_mmio.c
+++ b/drivers/virtio/virtio_mmio.c
@@ -692,6 +692,7 @@ static int vm_cmdline_set(const char *device,
 	long long base, size;
 	unsigned int irq;
 	int processed, consumed = 0;
+	int id;
 	struct platform_device *pdev;
 
 	/* Consume "size" part of the command line parameter */
@@ -700,7 +701,7 @@ static int vm_cmdline_set(const char *device,
 	/* Get "@<base>:<irq>[:<id>]" chunks */
 	processed = sscanf(str, "@%lli:%u%n:%d%n",
 			&base, &irq, &consumed,
-			&vm_cmdline_id, &consumed);
+			&id, &consumed);
 
 	/*
 	 * sscanf() must process at least 2 chunks; also there
@@ -710,6 +711,9 @@ static int vm_cmdline_set(const char *device,
 	if (processed < 2 || str[consumed] || irq == 0)
 		return -EINVAL;
 
+	if (processed == 3)
+		vm_cmdline_id = id;
+
 	resources[0].flags = IORESOURCE_MEM;
 	resources[0].start = base;
 	resources[0].end = base + size - 1;

base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
-- 
2.34.1

