Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796565146;
	b=pnxP6ZsG0Ea32N4QUM+G9NU0ci6tST8RHAlruJCyznjdUeQEOWkKQcWxqauETKIsFbs7
	 u0har15d622Trpu6hBv9sXVMePNd+KN5glVpAS9OrMmx27vq/Wyt7FBU8QMeRhnaSpQIr
	 7tpTMhOd5C96vl4XQmNYA/Ta4TJTYG0bGwidVV/aaq9PIXoSyxySzbNIQ81HDik1ixpKJ
	 c2yS3voXn3+Hy9qLs6YU46+zzToFy0vNZ/m3esOjX54piRMnGCjTJ6OWkYxlTfr4pa3RU
	 8m3nSOGPyI/zggi/qPtKrjNPwGXA+WC/J6GfzqW/pRn2+08x9DpXn6TqBKxa6UuLJVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796565146;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=DADB1XO/YMlrKYoEmUVsyKj1/Lf/NVZ7Wp5vDaZW9GE=;
	b=B6zepnIB8mRx88jyoDW5K6mbjZqpwen5hIGOrT/DRc8C43Enhn/Opr7bJWXvXP4IXhc6
	 3AerTjtvRSRaofJcTVTfD+j3H+ubKII0Mk73ut7Cw4kpZcHbTt16wStUgCpaQGnZrqJ+e
	 vN/X1TSFWrgODndc+pMWrhViSrZNQLjBbTmVi42hus035giaIP8qNjpxfzWeHRz3FTQ2+
	 TCI61+2AsUDHqhZatElfAwuktCwT/APH0Q6aQlGeG16K77tawTC70UtpA8QLD9t6WPnCy
	 yCD+hITYBW8pz7ShHAJ8ox7lXaXBB/c53tatM6QO8qTNJLXk7EYkHfquR7tyTTApiuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rd6Z8Wc0;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37AAF606A321
	for <virtualization@lists.linux.dev>; Sun,  6 Dec 2026 13:52:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37AAF606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rd6Z8Wc0
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bb6ba3b244so18982175e9.3
        for <virtualization@lists.linux.dev>; Sun, 06 Dec 2026 05:52:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796565145; x=1797169945; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=DADB1XO/YMlrKYoEmUVsyKj1/Lf/NVZ7Wp5vDaZW9GE=;
        b=rd6Z8Wc0VdwWBX9Po3lRijc1fz2HWLHr3KnG2BwSwdu5IMDtk2AovuRvbzeRz7Augs
         RE/FQQdvw6pJd8Yu7FU1BnzVKzPcbVxH2o89kENYn1Qyy1bZqYSlouVPofMjU1FLo7lW
         NfS90B10wGGhJM2q/oXJi/lx6r1l+zcDpcmRzDBSXaQPDSSXh7JH20MC0/HObuOg4KOX
         +SkK7F4LIQsQXuin2+zKVxOFKZmY+prx/K1RSB9xn/04U3tWJknayLjMsMWtlvDWzYAv
         npc1hZ87vsvscRdhfx/7PYqMGpT2UfkJrmJnH29o2QUag3RxWQFNWG3Rj4HcZ6tnZsCF
         Kl+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796565145; x=1797169945;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DADB1XO/YMlrKYoEmUVsyKj1/Lf/NVZ7Wp5vDaZW9GE=;
        b=Wl77yU1LTPiYPlUhvrMY0TuKMNvxGqYvMAvXwAMXZQUopK4l+XdWvzLrGXHHV4XTwu
         SLdTiVnr+VjDS9wvLrjAXnho9otZfiwIOtVufn0YMtuvgP5nDWVAyPIea2wA5+oxUCcy
         xIKsGcFKl9a0Q5J5D2gqMmsipcICknftoPNUhsJ+WTLDNkU5vOdfGx/35z/9sUlGC84U
         GN9En2X2SxDQLnAh8DF44XlaujijCjPEhjQrzbGG63/d6zXqOges2YqlW8fyCEuxdjRj
         qfnFvVrttshs+RiOtcN9K67bVVw8qcGWtqmlgl1Zi/oS9wPliQQ/uPwj2jw5T2TTj51C
         aW+A==
X-Forwarded-Encrypted: i=1; AL+hErGws1C+Hk/zAX6qZkS12HXnBzoMsG4YGC1HuflAIL40nreZKw1K6qZ3qvRZGCPau9HIl+d8x76VZ14M6XmeBQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z9+ftlk+czk3hCNOCT+m79NXq5epTz152eufz0wDjDLDCSVlx9L
	dvcHdfDJuxB8gv2P0Zj+TkoHdWmxCRb8ST8kBBW9agiuFW4NTuJYi7wR
X-Gm-Gg: AZFdTZdf0mJVSJSRqZ9s1JrxpBZdZsxNv+dXUHdY72vLNZfSXphWYWhMwWmBKtigwgN
	pWA1NJ5UGteP4DLcEWoEq2Ax9pXDpe5+Cp73k/sERaPRcEC0qZBdO+Ewf70HXwv6PjtYrvWas16
	32rOBS6QQvirUkrt4K5cJ6EUq3HbMj8Vu18LwlW+lM54LnlGiAx/Vmh4g2PkBC481VmJ/0qNQ47
	khE43T3ERw9R7TMAEAJd4QpOKjhSYePfaYmAZwOlGqvxLkPsT3TUztuEwV4c68Wq2gaZox4rgys
	rlX8nhGQ4Zga6FpGxBUpf1EN3iA7808OstJl2WYfhc5E5t/Am3jR/HQZDoxFX9FblmSvfzDIFl0
	Rgmix/WyCRS6965QhJonW9XPJp9dFBZGT6TWQVdgnsD8HzTZeRiOItxD9FPu1Rzhj1sxIdr2xHB
	RMVTX03A8vdJbmxorjUBlIm6n6qpZOf+8tnU8f7UKC+HNZ08U2cYE4x7sCwR/cBOks5eSLmmVsV
	vWkfh0NTGY5jl/Pw2orubt3o3SoIHumVBGtR6zL1ziUN2bsmfl2Uk85mr0pEYZlVeB71kWtBwp3
	pKjlaFv5jUMuOmlGZ+yUok6d7+Ql
X-Received: by 2002:a05:600c:a55:b0:4bb:e5d9:d42 with SMTP id 5b1f17b1804b1-4bbeb91f3e1mr156598975e9.35.1796565144459;
        Sun, 06 Dec 2026 05:52:24 -0800 (PST)
Received: from fedora ([2a0e:424:154a:0:edd7:fad2:eec4:4c5b])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1723b8ab8sm17132693f8f.20.2026.12.06.05.52.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 05:52:23 -0800 (PST)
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
Subject: [PATCH 0/2] bitmap: add bitmap_all_set()/bitmap_all_clear() and use in virtio-mem
Date: Sun,  6 Dec 2026 14:52:18 +0100
Message-ID: <20261206135220.153130-1-alessiomaroni0@gmail.com>
X-Mailer: git-send-email 2.56.1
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

This series introduces bitmap_all_set() and bitmap_all_clear() to check
whether all bits in an arbitrary [start, start + nbits) range are set
or clear, and uses them to clean up open-coded find_next_*_bit() checks
in virtio-mem.

Patch 1 adds the two helpers in include/linux/bitmap.h (with compile-time
fast paths for zero, single-bit, and small single-word ranges) along
with selftest coverage in lib/test_bitmap.c.

Patch 2 replaces the manual find_next_zero_bit() / find_next_bit()
expressions in drivers/virtio/virtio_mem.c, resolving the existing TODO
comments.

Tested with lib/test_bitmap selftests (all 454551 tests passed) and
memory hotplug/unplug cycles on QEMU x86_64 with virtio-mem-pci, as
well as W=1 builds and checkpatch.pl --strict.

Alessio Maroni (2):
  bitmap: add bitmap_all_set() and bitmap_all_clear()
  virtio-mem: use bitmap_all_set() and bitmap_all_clear()

 drivers/virtio/virtio_mem.c | 11 ++-------
 include/linux/bitmap.h      | 47 +++++++++++++++++++++++++++++++++++++
 lib/test_bitmap.c           | 38 ++++++++++++++++++++++++++++++
 3 files changed, 87 insertions(+), 9 deletions(-)

-- 
2.56.1

