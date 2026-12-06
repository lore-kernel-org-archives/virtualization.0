Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796575023;
	b=XfsoJKfOBwPYTPtof4xzCJs3svrqQYfjOwzpK7UGmPtVUmBySPb7cp9QecLoT5aP9B0y
	 IJTujrAARVZwVdBCrJo1sVpzMXz7MIYPaThuQZhUbGOmIMzirkehcfGRyZ7lqyu8XTqSa
	 +XtyjHwDAuA1NbU7Ct+5qZTygqj9wbe7E97Q0UD8EzVjc/414nkUyRyKMHKQ0M6An9lBI
	 XVIqDHJZKHC2/5n0ykjogJBUCfOBJKyIKLJxP5QYnDxsRMzh3wb/7U66yFwBNN5MzHM72
	 B/V9X/7lz9I2aAKOgMJBV7fs0W1qzaeSe9osw8YvctD4jrsnHxpvTbFpegvM0jnOXZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796575023;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pPI2gitWIPSVlP752sNglIVpn//g/8gn0BY4tEN7XLk=;
	b=ADSWu0UimUnxp0aA2DnMVsT58tzn3UYdq8nF19VFovFShs3QQS5l3wAWFyiAdzNFDCrs
	 9rHT8jZyvsNgWmxi5NSuYiFyczFi+uiQy3E8WREGyPAYCPZHLXITqcna6eqy2oC1ztSFm
	 2c87IocZZDUCaAoasJyT1SqXWveH+JXEt8kT7qJX1RcTptNhlKuk53vwgN8m4b//Tdy+K
	 EdGVcYq890AsnvhsJ6JaccTs5IPRCFfd9kObbnF5OLFZYKwGg9xZ6X1VEcL2Lvuue6KMe
	 cv6NOncO2pU8OqJHTwUSyUmyNLbbkLgBbytu8NXt+r1d51zsb2WqAcojpVH/SYYXctQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eksghlsT;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E15C1606A330
	for <virtualization@lists.linux.dev>; Sun,  6 Dec 2026 16:37:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E15C1606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eksghlsT
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bba5e17728so17593825e9.2
        for <virtualization@lists.linux.dev>; Sun, 06 Dec 2026 08:37:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796575021; x=1797179821; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pPI2gitWIPSVlP752sNglIVpn//g/8gn0BY4tEN7XLk=;
        b=eksghlsT+dpW6tXLFtwf9Bmf2/A+YXVOlnQNgYCNvyGdS9Yd0e2p8hRL+RplMejv6G
         ULCnXEPTszDvDTY4fPEMvN1KLq7Nhq5hlwX2c1Bq6EJ8I0o6BaIO4junt5bdDTuuV45+
         ms/zMNZ3jPKnndy1OCiuvpv4utdmQ2COdaMawhAA1j8EKoU3JcwmBJCOOQhyMNAVSynT
         40v4rBBPuw6+CJzGMMfcUf0OVUhLO3328SP7BkmOFBDwJI1Ez4xWKdkFZIQG3f7jLEPz
         o4ouVlbT+TOVqngRtW7/i+avfsf173T4OR4CY50ffyKoChCX4LD3+KFs3aVmLagH7iCg
         vrPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796575021; x=1797179821;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pPI2gitWIPSVlP752sNglIVpn//g/8gn0BY4tEN7XLk=;
        b=oLUnnvDHqoqnMoWMj/YHff5w+nMYkBpCaaX/mKVSmoW6/c//6bJOt7CbG3WMjgcVk3
         lKY93mUMcohjubKfyVVPjR6KeQZq6znF6fnS1FJdx9HQCNj6hzfIcecNv1PKJlU/835Q
         CXps52tx5f5kkefkfxAszIB/cGxLVlVVIYDpq+y8VP92rrR967VjS/2AzCLBrVrqmVRz
         lE+vMkULEp7qlA+g95B0lSWorTsjb5HRoC5VBWXaOMQZGH/sWr0hc6jA86Rl9H+zTMZy
         a7qN32l1f1gihmjO7c3tv299vZ0c4VqqagA18ybgKkuF6aiqqPXvDNDqVGN+bWmg5hlQ
         qktg==
X-Forwarded-Encrypted: i=1; AL+hErHodZvK3a46o+upp+Dz8uoLu8TxREb98Y43hftdrE1z/ep6usRVXc5J1bECkfEdwz0Vd6Dxx8lDWzIi7wUACg==@lists.linux.dev
X-Gm-Message-State: APuU4Z/WD+doiaK0N+0aOF/iQ69kfPWF9kqgxeoEqbFl02vYQCJDhxDk
	wU9O0Tr33K4KkZBQRW4IrqICiWMfCx4q2+fM+ZEWcfeQ7Zei6ZMd+e4S
X-Gm-Gg: AZFdTZcJ6sUYp0QzJhTCmLjRsdRf2sq+Yh+XDozbCtytvcDspzPRHIUMDDbORMx5c3t
	b6shW2wahFNHv8omprwy6ki8BB+9kyQWU3YpLBvCdP+6aqg8glT6Aqsj/W7Vuv7JrwYncGPqoEK
	x5XCY9fjRsY80Na4E7TkH9cd4Z/eMb4WpediB9SK7qdDF+rjosl8Zq5fDdieX5B/niq9VjsklE6
	d4A6yCtAsqhO76uuhDugwVDmziGe2MOkzqAoqv1JUv7l+SaMd+5PM2Rs3/fkVMiSXsTjjlyb3tM
	3ZndYl6b1r6sH3/Ey7zeHCoCfABUJmVnOGY3ZjlA8HAPdk4tYflLbQOEJiS4Qd2cYbO5Mjg2nvu
	Desbah7cLivBFpQoNJH7WqFgwpzKUOkzF8rAxWKffi0qEKkG4b6WFkfS2XkHn90O7AOeP3IB6nu
	Y4gHsGveoFj3dINMNoY5jsv24XQGtqzJKcU6nLmEja9bPcDsmwkP3UDKqzqbPVzfa7PuprpYCsE
	rdgrEIGMV12vIFFhGvvKE1kwBNiovPPO8OYavtODj1R37rCcUCwXmg2+Sw7CfsfQfflXaqTjcKg
	9/GbQkUdy9K1l9hMTnLojOKlaJY=
X-Received: by 2002:a05:600c:4444:b0:4bb:781f:6067 with SMTP id 5b1f17b1804b1-4bbeb6fce60mr169415635e9.1.1796575021270;
        Sun, 06 Dec 2026 08:37:01 -0800 (PST)
Received: from fedora ([2a0e:424:154a:0:edd7:fad2:eec4:4c5b])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe06edeb7sm543103115e9.11.2026.12.06.08.36.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 08:37:00 -0800 (PST)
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
Subject: [PATCH v2 2/2] virtio-mem: use bitmap_all_set() and bitmap_all_clear()
Date: Sun,  6 Dec 2026 17:36:41 +0100
Message-ID: <20261206163641.430682-3-alessiomaroni0@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261206163641.430682-1-alessiomaroni0@gmail.com>
References: <20261206163641.430682-1-alessiomaroni0@gmail.com>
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

