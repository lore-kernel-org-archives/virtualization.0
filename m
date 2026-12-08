Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796707840;
	b=eavFLwlrsZyZB3OWHhTebVXpiCj1K3zIJUxqZdYgueAC23gRFvCQyBqQYikeHBDauArP
	 0jWMY55O2sEqVjyETcqcEq0qDH+yd4TKBAE1Ow2YJdnX3H/LHVLE5Pm7sE8pDbgOsknSH
	 gVde+eN4kpxsviJdyyqiy5m586TEa3SGZMZhTS0THqXJi6pR3J4hVOaWmk3oQm6TtL6AO
	 R0SzwZv8D2TVUQVNndEo4qg9vWwU1AwSg6I5hYPKztcBczBSjbnsez9zWmp2iM3Q2p1L3
	 S40pic9oxIjAdgT0o/asXbzN5VgMcStxfNzZiQ/XB3kPVgd0391WFHAcOnkGPYOd44w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796707840;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=3vb8RVBdg9bAbTjTs/fDx2/clpInp/XtHHRmpF/qdAI=;
	b=1/h6XzYsiYbThyTU+ilGa3wH5n6YbKz1ZTX/NfsppzrmuQwnb53cWooeZ2Cyxh5UmCAo
	 RstLqu/T1BMVqPnmNMdoJKpoJp7y9XKSUwAAeBreSDtX/sqVyj1Z/CdNFRNE7lTl8oqdf
	 djJGu8vUAZN5YGMoO2r9em+Fi61fFEai0N2B3FI9YicDCYDNgEvN/X8mmoTUvTxDq0Dvj
	 LrfTP4KwCXk3rz3AcgexRZ2OE1cZqSNhJU6BY5+xWPO33pe6Bn0O4abpT00C2gmKymS85
	 gUlIt1/bsNUVii7KdWivbbwEnIqjqKvC6Id9p6SmdP9TFMBKDyTQ9DkmrwNbWtn8tuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="eEL2HqN/";
	arc=none smtp.remote-ip=209.85.161.46
Received: from mail-oo1-f46.google.com (mail-oo1-f46.google.com [209.85.161.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9C5C606A31D
	for <virtualization@lists.linux.dev>; Tue,  8 Dec 2026 05:30:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9C5C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eEL2HqN/
Received: by mail-oo1-f46.google.com with SMTP id 006d021491bc7-6ddef424972so3609531eaf.3
        for <virtualization@lists.linux.dev>; Mon, 07 Dec 2026 21:30:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796707838; x=1797312638; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=3vb8RVBdg9bAbTjTs/fDx2/clpInp/XtHHRmpF/qdAI=;
        b=eEL2HqN/54jKcoSrOXuMboRoCDtqq8dU80DEOqQQhF6uqh17Jg8qPjNxkABfcGUAKI
         ze5HNunM8/m+X6YAdy4ygKfc/oiyr0718q3lHkojgipbA5y14sejyP1NGXLazilzGzzb
         QQ2jxY5kRuL4OLEI/+0+Do1i0ZRcaArWnO+fNk31pk1oeiUFQznOuJomBkA9QrKfV32+
         /UgY/31nENt4TgBHrfyN7CeIRUWqNy3zL+5xE9sNu6RnO0T3+GKmnzT7OxYRD6kJxpw/
         t5110asGJwfgtJThS4DxJdYt+Pc6COssAeVtga8Eg6PO7tZCCxN1m3xR5Ec+q8Smy/Dd
         cJBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796707838; x=1797312638;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3vb8RVBdg9bAbTjTs/fDx2/clpInp/XtHHRmpF/qdAI=;
        b=0yB/9suOxveQa50jtXRW3uxPRSxe2Jk3d5ESydP/T3yLDySE+8/LRtgh4TPM7Ibq+A
         BAiZSROIwolkCURjD3d9dOjCjbKfrqA1cR3Munj8lZImUww9HOBE4a+lXUImknd9zkPb
         XWOCpXJHcqZIr7utDvkcRHFP5UdF9dONM3He/Y/tVE9/uvb8OSAZK1zLtgNcLqelKZtV
         5jLrAyQGod1AL9Scaqgvy4+1bpTjQ2/eZWu3691bLO8FVpHrAgXw0Aa5GD2HeVzXMVWR
         ppO3i6UdoIaXvf4labcvbl1i8AZiaCVoxHeVueUzOISXduDVVltQMeiPpgF0CVcDqjhp
         91TA==
X-Gm-Message-State: APuU4Z8jqa9+jUt3dxqadpEmPpNNEgv8sFTKN/4GZ+Lne9os8Zw2zv5Q
	U6ZzSq4iuDaIWCPeQwQJCpSTtjy9sLoU3+8uRNT/PyZCnuvtqpYTlrHR
X-Gm-Gg: AZFdTZfPxOB78SwETFDdtweplS847nVtLpGSWh8akhboY2K7EZmv5FEWqlzr3zZnJ4+
	XWiNEcHtE9d+wCWnAEQfdRV47U1PGCvnBXGKtuZDuofqToJMDyxHht/oSqPTSXjSDTxQ9eciJ23
	8kDxo2oDQ6LPte1QUN24tjGJoXBw4O0QER2+fU4PG1WPAI/y2Q58MUJoJJtBaQFRXcAv3N2vjT5
	iPCqtYZLfBioiNd3CSP4Nd/tOSv+i19Q2L0viKMHcGZmkTePWP73jSFZCH+fc+pRA5ekUFdO8vg
	orvDVqBA3KcayKBJKrMsD2yePvjGIuw44lPxTvxAPHoDv4yM83lDWikNwpv9N1ONt1pq9aPp0OI
	h4wfwHrn3LJGMwUO5H8IhYOO+nt0IqgTQFuvPSTtUEL/LqikB7v4dDD6aqqrteu8Lm7CgN1sHZ2
	N9+FMLaq9b7ne39CRHjUmBQQeysPjqGSFG7zVWISTBjmjZl1sb3uvGV4F+6YJ1jseUypTUcjPZx
	XGTg1kUPc155hxo5PA4kNibCrFmfC51Q9gdeja0g/2izE7cRFEUTz3PK/i84Ltqxe7B2mpHVk9x
	S7CQzXl4kQETvT3iNQtWLASyv4GKiSuLaL80PCtjA1gyBGN431R3roP7Q0GCGoDxHiY3SLgsmYW
	x+ctSOc6bZQ==
X-Received: by 2002:a05:6820:a506:10b0:71a:e96b:d51a with SMTP id 006d021491bc7-71bf2072bcemr6994317eaf.21.1796707838555;
        Mon, 07 Dec 2026 21:30:38 -0800 (PST)
Received: from localhost.localdomain ([72.12.197.23])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71beef0644asm11429916eaf.1.2026.12.07.21.30.37
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 07 Dec 2026 21:30:37 -0800 (PST)
From: Aditya Tipre <tipreaditya@gmail.com>
To: dri-devel@lists.freedesktop.org
Cc: virtualization@lists.linux.dev,
	airlied@redhat.com,
	kraxel@redhat.com,
	dmitry.osipenko@collabora.com,
	gurchetansingh@chromium.org,
	olvaffe@gmail.com,
	tipreaditya@gmail.com
Subject: [RFC PATCH v2 0/2] drm/virtio: avoid full uploads for rotating dumb buffers
Date: Tue,  8 Dec 2026 00:30:27 -0500
Message-ID: <20261208053029.14359-1-tipreaditya@gmail.com>
X-Mailer: git-send-email 2.50.1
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

On a virtio-gpu dumb framebuffer switch, the driver uploads the whole
buffer because the host copy can be several frames old. This series
uses confirmed host contents and a short history of plane damage to
compute the rectangle required when a buffer returns to scanout.

The feature is opt-in (virtio_gpu.buffer_age=1). It applies to native
linear XRGB8888 dumb buffers covering a single software 2D scanout.
I would appreciate feedback on whether the upload savings justify the
additional completion tracking in this path.

Changes since v1 [1]

- Give checked uploads private command IDs without adding a fence to
  the DMA reservation. Validate the reply length, fence flag, ID and type
  on the command that owns the upload. A matching host error, including
  INVALID_PARAMETER, retires it without confirming the contents.
  Ordinary commands retain their completion callbacks and wakeups.
  Publish ordinary reservation fences only after successful queue
  insertion so a rejected command preserves an earlier pending fence.
- Invalidate a pending upload's claim when the framebuffer retires.
  Keep the buffer referenced through dequeue and defer the final array
  put to the object-release worker.
- Track explicit writers and invalidate old contents on sharing. After
  one confirmed full repair, a shared framebuffer uses the ordinary
  damage path. A failed dma-buf export keeps an unshared buffer eligible.
  A transient allocation or admission failure permits a later full
  upload to establish new history.
- Check plane eligibility before merging clips for history. Cursor
  motion alone preserves primary history. A confirmed empty upload skips
  the wait for a queue slot and the DMA sync. A binding change still
  updates scanout.
- Stop admitting checked uploads before suspend. If one remains
  outstanding after five seconds, return -EBUSY and retain its backing.
  An unidentifiable checked reply forces full uploads across the scanout
  and causes suspend to return -EBUSY until device reset.
  Invalidate history across resource recreation. Device-wide recovery
  and imported-buffer DETACH policy are outside this series.
- Extend KUnit coverage to retirement, reply ownership, sharing,
  resource recreation and suspend admission. Guard partial test setup
  during teardown and use the existing driver module license.

All 16 transfer and 30 damage KUnit cases passed on arm64.

In the companion IGT test [2], two and three dumb framebuffers rotate
over ten 640x480 frames each. With buffer age disabled, each subtest
flushes 3,072,000 pixels of rectangle area. With it enabled, the totals
are 630,784 and 943,104 pixels respectively, reductions of 79.47% and
69.30%. All 40 host captures matched the reference scene. The metric is
the sum of QEMU RESOURCE_FLUSH rectangle areas. Bandwidth and frame rate
were not measured.

The base is drm-misc-next with two external prerequisites. The vbuf
cleanup [3] is by Nguyen Ngoc Thang, revised and posted by Fei Yu.
The obj_restore_lock lifetime fix [4] is by Abhin Parekadan Jose.

OpenAI Codex assisted with design and implementation.

[1] https://lore.kernel.org/dri-devel/20261205063321.56168-1-tipreaditya@gmail.com/
[2] https://lists.freedesktop.org/archives/igt-dev/2026-December/119692.html
[3] https://lore.kernel.org/dri-devel/20261103085314.3102802-1-fei.yu@intel.com/
[4] https://lore.kernel.org/dri-devel/20260929070714.169412-1-abhinjoses@gmail.com/

base-commit: b5a1ab58fb6535064d79c26f3d53936e88769339
prerequisite-patch-id: dc35fdf21304890860494eca3f2710e345445342
prerequisite-patch-id: b68b634f992aca5311cea959a14deec672af1ca0
