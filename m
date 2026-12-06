Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796565152;
	b=C6BCLuYsNf75LPOfL/lHItNw3rEH+a4URfh6Kfmh9DZNwHBBfy5lK5xo1NuIvM6hLF0W
	 ECIEVDrK7Q3EChAJaz5S/kNokfB7QLyLmHhOnGWlBa5FL6VQl1ADHApO4VeQLkWPfjKm2
	 ZtGacQObTT/xZq7ChXtCnroxNgmemLB3+7nd6WH1Y3GhIpyfFa746lyqdmJJTVkcSrQ9a
	 6pd6ireeZ+T4YGakSCRXZPxJLQrXxCCvIYAH1eZcK5E1Tm85FsCttxSTfT2AvwznlPSlD
	 XFmIaiiVmtZxCA5dMT8MeNrTC58tZYQYH/EC8Rmm2aek8K5wdSIdQ87TonNJ5z2TMWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796565152;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pPI2gitWIPSVlP752sNglIVpn//g/8gn0BY4tEN7XLk=;
	b=Sa+XXh//MZ+x4h/b+MuAGOvGFkuS4pnSlI2oN+SsFsdcajRl2OjoAPwwwkN0NYlBDBMT
	 dWyhCRk6jJpDtrva6zr9bjGSJeUB0ZA9+zLGLIetYf87xOv9AsJQnRShn3f4GgKrrD3Rc
	 /r3lcOZaLvUSfMrzRozgoC6QEMPT55dmwbRa/ZMGo1+O+LhikR1Ka+p4XeUSM3V5rw8QN
	 1o8v1CsBnGoGDZ+4PJfg9pfy85MliC/UyWtSMN5UH4KKbx2NGdEA0fjd+OYKpA0Wy2+rI
	 o3OX9wmqb7DMMn5Akmzr/uI5KCTdzAFlldEZB6Fe/Iu8GpCBbw556NWjptPQpkyTFYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LOvq8a8v;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2B62606A32F
	for <virtualization@lists.linux.dev>; Sun,  6 Dec 2026 13:52:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2B62606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LOvq8a8v
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4c84abcb549so1951894f8f.1
        for <virtualization@lists.linux.dev>; Sun, 06 Dec 2026 05:52:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796565150; x=1797169950; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pPI2gitWIPSVlP752sNglIVpn//g/8gn0BY4tEN7XLk=;
        b=LOvq8a8vAmEPeIuOz8XW+BMO1iByhVtrXBmbiV+Ei/0qSS+6l5SRgX/GqWFVDAe++0
         ElgKStivCLzH4qrAjZjj9RWkmZTRYYlfmGUSf4rjldfnq7i76S5Dc0T4v7VSsm6RnGF2
         EQVma2lEoa5yxJ3pxrZzldM2bk/ubCusiSOzf6u9qk81aKm1z+MFyQ/jwnsGjpVTeg3J
         B8MsY4SJmkaCRWgb+sFuuj/n/JfXuYBWeBIZW86LcODHr52+eqvXZYyWY3G7ddGborDz
         cIngwld2xx4Z9MdXYQKu6PwFAARFEBvv86jSR0BapY9Y+ku+imh4gJSXrkNh5T6mnHuZ
         +KWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796565150; x=1797169950;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pPI2gitWIPSVlP752sNglIVpn//g/8gn0BY4tEN7XLk=;
        b=JkkbtlDQrfuoalBQiTJ2P2WN2JGetzpD6dOliY+JDgCAQHxVcECYh2QTOhTdlkgRhq
         vXO2FLHtx9VJcoocatocljsudKq1h/uUuRN37G3DYZmlfNjPoN/w0PbS0i1Yqh2EF4Ug
         15Lijp29foBo+AhuBdCR5Wvka1fn+c4xBh5ghf8MXnGcwizL596NU2duDMgTkeo2k0Vc
         wRS3uYT2yftItR+m7wR4/qR2uES6xhRx2oK1mA/0SYcKZj0s1nl1nXrQ5xvpOBxRJSut
         sg4Qg/+yflnF3haNY8jKsnfZMyX8jwbUw3RwuUF4VAAllFH07xtNFiTp9GE52VeBNdh4
         zfjw==
X-Forwarded-Encrypted: i=1; AL+hErHxgo1UIpsLp5krvxNNsw97b6pn0sMR0Yf5bp0zUN0/yytYQaB+2ZLSAF8VTUXVVvyy4mH+UvDF3TOvfiAe5Q==@lists.linux.dev
X-Gm-Message-State: AB4q+uGZ+9oKvvli6pn2iYZ3bycJLCuxBXwobXonxvQwS+L12Fy9aPbL
	NALQtQ/pmdXGIFUzSWlYucs7tHht7xvjrgMmKmtynanyK0YFdJCJeO97
X-Gm-Gg: AZFdTZcCy/RoSJ/RpmnSeixiHDpfifKF6Wgf+shJyJlTYTwAh30IaTNVQmazalCne/i
	iz2fn/quv8yLlBvXII4YpoNx6/PKq+lr0AyET9tEITPDLkWm/vzGP9H4F85334Nb6V3+MMg4cyf
	81CM2pnj3TYgDj4JBoF+P44OkzODsRaG2+t8ExRqhMjKFgITmRlU6GcJUKDM5qZFlBj2RpQ1gQE
	rhsih3SMSeNRW7OA4Ew84ruO9bKcMlOTREpbnTP2VUfe6jmGfPBPO2pAeer6l/qcqWmfns7rT2E
	nUeH41cB0xomKb9jn73QW2Cmyj/GP6hSs3P3H5vDpA2EWVezsfaqy0uck7JU0iv0yNZ5t99rTRT
	IEGhwVuNQL2721fsAYsmz/CWdOEqEeOnb2mNl3rUX5vQ0Q0TQZJxCqrFEjutA9WMZq6VBbFlvR/
	HuUfRb21Qy4EGKNCdrxzanfJ3JRJ3JID+BBpmpMQwreX06zY9TvKYSRXUL2GMt7pCP4cIMzjXpu
	Z1ZSBa2poC0gQDFNC3d2OZNULarbDNtrsjjrDpl1CzcH0tZG01N9M9MjCQKM6CPK9Mr5ftkvzwb
	9BbQ4OuNtevBDH/VzP2FBxhJLMVtUV2iYAw4EKiGOHuLktPU
X-Received: by 2002:a5d:5e8b:0:b0:491:92e5:b5c2 with SMTP id ffacd0b85a97d-4d1e89e595emr14518244f8f.15.1796565150251;
        Sun, 06 Dec 2026 05:52:30 -0800 (PST)
Received: from fedora ([2a0e:424:154a:0:edd7:fad2:eec4:4c5b])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1723b8ab8sm17132693f8f.20.2026.12.06.05.52.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 05:52:29 -0800 (PST)
From: Alessio Maroni <alessiomaroni0@gmail.com>
To: Yury Norov <yury.norov@gmail.com>,
	David Hildenbrand <david@kernel.org>,
	"Michael S . Tsirkin" <mst@redhat.com>
Cc: Jason Wang <jasowangio@gmail.com>,
	Rasmus Villemoes <linux@rasmusvillemoes.dk>,
	Andrew Morton <akpm@linux-foundation.org>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	virtualization@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Alessio Maroni <alessiomaroni0@gmail.com>
Subject: [PATCH 2/2] virtio-mem: use bitmap_all_set() and bitmap_all_clear()
Date: Sun,  6 Dec 2026 14:52:20 +0100
Message-ID: <20261206135220.153130-3-alessiomaroni0@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261206135220.153130-1-alessiomaroni0@gmail.com>
References: <20261206135220.153130-1-alessiomaroni0@gmail.com>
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

Replace the open-coded find_next_zero_bit() and find_next_bit() checks
in virtio_mem_sbm_test_sb_plugged() and
virtio_mem_sbm_test_sb_unplugged() with the new bitmap_all_set() and
bitmap_all_clear() helpers, resolving the TODO comments.

Signed-off-by: Alessio Maroni <alessiomaroni0@gmail.com>
---
 drivers/virtio/virtio_mem.c | 11 ++---------
 1 file changed, 2 insertions(+), 9 deletions(-)

diff --git a/drivers/virtio/virtio_mem.c b/drivers/virtio/virtio_mem.c
index b28d2da7d5b6..19362d3107a7 100644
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
+	return bitmap_all_set(vm->sbm.sb_states, bit, count);
 }
 
 /*
@@ -564,9 +559,7 @@ static bool virtio_mem_sbm_test_sb_unplugged(struct virtio_mem *vm,
 {
 	const int bit = virtio_mem_sbm_sb_state_bit_nr(vm, mb_id, sb_id);
 
-	/* TODO: Helper similar to bitmap_set() */
-	return find_next_bit(vm->sbm.sb_states, bit + count, bit) >=
-	       bit + count;
+	return bitmap_all_clear(vm->sbm.sb_states, bit, count);
 }
 
 /*
-- 
2.56.1

