Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797446418;
	b=ZIDi8cifAmKt8KEgmuEswuTHMLWJvQc9xysifgxA6js1XMCKx1P79XTZyVke1sI1bQ7L
	 fHq0VE4+EIaZsMVQ6RZpC7vuj2xSe1uR0zPjpgwTM7BiYRpgfMAufWlbOh6pprEGovrA2
	 D4XE1hJ+o/ktXO55xcRT9Cg8R+kzfQiDz9HjDZlovhJ2FdoDBq/q8A8YeVgWdaYRBIwGL
	 pQmoKhwwnoQsPYPHkhX+WGdre21cJfpOESdsGBVNSPyynWbOUULvZ6Apktfkh0vl2TB17
	 Ju3jzR45PtDoHajYnLC1FuUIpjcl2+H3KFMYRvmgg2fQ49JiTxci+2h65Ngc8GGKQ6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797446418;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cwmEZDFfu/aEEKLg43NIGld+1YcWWUff9kzpdTXhDTY=;
	b=3l5Ei33K0Fcy67hvhdU7ypjbqXERTBQa0oh3k4ezp6jDRhE5qED/ZxaEIemv1r4nvJTT
	 1bW3j7HwRZMbE+vt7AmZL7sXHD9cI5xEEebRIsLP13toEPRwFRDOuSysFH8HxjuewRaNq
	 KNUyKXdM5VDfx7V8XttxlSacsKft8YTEj3ggxWLK9Qt3tqEQYoFHKq8zSJu5Ug+HXEdvj
	 I8hMPVwhcRaJCEkCvcPb+XOhTSAygx7UVzhwFrt3WR8yTXJPJdwYJQRTcK0bE7OOIHkA4
	 R2Kad4b1JeU772nDJuinBdHiPGf4oJxB7FLiPdqwd9aLTROYwd3/IQfASj1sNmAcNvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G2C4mBo+;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98291606A32C
	for <virtualization@lists.linux.dev>; Wed, 16 Dec 2026 18:40:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98291606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G2C4mBo+
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4a358881793so1445192f8f.0
        for <virtualization@lists.linux.dev>; Wed, 16 Dec 2026 10:40:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797446416; x=1798051216; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cwmEZDFfu/aEEKLg43NIGld+1YcWWUff9kzpdTXhDTY=;
        b=G2C4mBo+kRImumdh0ayteFjKOsAN0qtMY8GwfDkXKDDl8r9J7U+HdL1raRyW0vsLJr
         uKho7mnlACPD/lcrkWcvSAYTG8xFQsWzFmNZ6n7zBQzYgEKx0iyimNXp0YhXMwy8Zte5
         FTLENztwVegmQpJQ+J4CIrV73fXyTgu/0P/2xUfZvoVaCus4L7EWWRcEF/O1SmE78fN2
         9Lq/fsRiGAW/K7wdb+o/Q5MRHcbyXq+5WlRDUuwjSLaXEH6/7uVkO8KpE/mlZr3iWPsx
         eznRSsEbJ3uBK/RtqlziFtl4SsbUSGUaHTKwQ5DJvzEiAUJIQ9ZrWbpWfAXEj/lPkO98
         7khQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797446416; x=1798051216;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cwmEZDFfu/aEEKLg43NIGld+1YcWWUff9kzpdTXhDTY=;
        b=RHmn5BGHSyElISUkbYKFJInyuFnSTCTliNnhC7ohkA4y9YTQseyB9XEbSWeC5vsciO
         O3LvZkiU+QuW5BWFtW42fPQ6ytHEJGXeouD3v29x+PSsifA6FVDDeAMkYKEJrggSjg7L
         vSz4mu6qGaXGL37+I1iwnUDGU8nPxoZcn3nhNNpCHhBUkmobKu3EI4/PtR3DLgrVuct1
         1yBDskfIG28409ESz0r+v/C6Bj3hdkWGx2okJ/B3G6I6/I8r0+SB9BTSFaRgDr2UHm/v
         OfCqy82/f8mnwSqqAh4FVChY7leyyhHsidG151UXWDnC8sUfIvVdGbej3yDO66yHOysP
         xsFA==
X-Forwarded-Encrypted: i=1; AL+hErH9mDiop0WZ7dCMUNu2db0iX4k62zrU/pDneC7e3v/7mOhSuSbQh1A+wsGytP0RK8Du67x/vj3y2AhWzOahJQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uFvrXBa/vJPlJ17uX2+etbdbMpWMdAPePs+3TS7gdSho1Kef/jf
	SuGogpZitpDbq2vjkn6dW1RLbt9uw8z38y08AtqoiNCddAC8kfFWLp0i
X-Gm-Gg: AZFdTZcmg6qUdo/QXBaW2iEShSMjqiEg9lUB27RdbbanA9Rp2Z0TXxSmxBcSPdNrn0K
	VrzXBjdDL3KPSSs1qgZZx0czywmiPYaRSuT3UQAMCyoPVOnNjxiTBz7IYggI1czvU99d+3krEJf
	E3Zyd9435avR+pQZLvrEPCHL9C5aab3r+0cyLq7TFrGwX/9bhsExKp1IKhNGoMm3d8jes0xVC/K
	+gDMvV1y8NjLhbFmwuOyW6q6eNQ/XI05+4YSI323x6rI86sEy8gqDNeAMzThfWpW6B2/XVI+gZu
	tBMAYlRuG1QxKM9XgsgJyxKi9fiv74cD2epp8dc9LclhZUMGNYBB+FMpqGqgv7h8WSm1dxnzHTx
	0VJRSPTOsGzsFgcUJ5iraBA8EChaFzuIUbFrE+9lxKskLgwL0kq/OshBp9ZvUFYQoLxBqL6pKnf
	/JsnvoZJK9iZtYXnGbFJJ4sRl9IAc2CvdSYmsoLJOldnZ1AkzxZ8A42wrqLLjDAnAaE+BIWXVOU
	iB+T7XBGEz648PWn3ijd1xIl1bO5Qzd90TFPRBGG6RpRAdAIm2UwEGePrPtnDmOmyRcuatSO4Wx
	t4i+ncizgYdqz0Ur4zShymi3S0Yjo+GfOiAAxoHH4pZGXuOZ
X-Received: by 2002:a05:6000:29cd:b0:492:20e0:f200 with SMTP id ffacd0b85a97d-4ea5bb7df47mr5386435f8f.14.1797446415974;
        Wed, 16 Dec 2026 10:40:15 -0800 (PST)
Received: from fedora ([2a0e:424:1894:0:1f95:4ca9:4558:4644])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327e5fsm8100461f8f.38.2026.12.16.10.40.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 10:40:15 -0800 (PST)
From: Alessio Maroni <alessiomaroni0@gmail.com>
To: yury.norov@gmail.com,
	akpm@linux-foundation.org,
	david@kernel.org,
	mst@redhat.com,
	jasowangio@gmail.com,
	eperezma@redhat.com
Cc: linux@rasmusvillemoes.dk,
	xuanzhuo@linux.alibaba.com,
	linux-kernel@vger.kernel.org,
	virtualization@lists.linux.dev,
	Alessio Maroni <alessiomaroni0@gmail.com>
Subject: [PATCH v5 2/2] virtio-mem: use bitmap_empty_from() and bitmap_full_from()
Date: Wed, 16 Dec 2026 19:40:08 +0100
Message-ID: <20261216184008.10246-3-alessiomaroni0@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216184008.10246-1-alessiomaroni0@gmail.com>
References: <20261216184008.10246-1-alessiomaroni0@gmail.com>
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

Replace the open-coded bit-search checks with
bitmap_full_from() and bitmap_empty_from().

Signed-off-by: Alessio Maroni <alessiomaroni0@gmail.com>
---
 drivers/virtio/virtio_mem.c | 11 ++---------
 1 file changed, 2 insertions(+), 9 deletions(-)

diff --git a/drivers/virtio/virtio_mem.c b/drivers/virtio/virtio_mem.c
index b28d2da7d5b6..47754e838bf7 100644
--- a/drivers/virtio/virtio_mem.c
+++ b/drivers/virtio/virtio_mem.c
@@ -547,12 +547,7 @@ static bool virtio_mem_sbm_test_sb_plugged(struct virtio_mem *vm,
 {
 	const int bit = virtio_mem_sbm_sb_state_bit_nr(vm, mb_id, sb_id);
 
-	if (count == 1)
-		return test_bit(bit, vm->sbm.sb_states);
-
-	/* TODO: Helper similar to bitmap_set() */
-	return find_next_zero_bit(vm->sbm.sb_states, bit + count, bit) >=
-	       bit + count;
+	return bitmap_full_from(vm->sbm.sb_states, bit, bit + count);
 }
 
 /*
@@ -564,9 +559,7 @@ static bool virtio_mem_sbm_test_sb_unplugged(struct virtio_mem *vm,
 {
 	const int bit = virtio_mem_sbm_sb_state_bit_nr(vm, mb_id, sb_id);
 
-	/* TODO: Helper similar to bitmap_set() */
-	return find_next_bit(vm->sbm.sb_states, bit + count, bit) >=
-	       bit + count;
+	return bitmap_empty_from(vm->sbm.sb_states, bit, bit + count);
 }
 
 /*
-- 
2.56.1

