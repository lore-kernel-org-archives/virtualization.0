Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797082958;
	b=AQpoZZ6plDSWKQpWfQyWc69eZ6QY119fgIz2HciP1IiQM2JHsYpKKTGUaq6pvx2QBced
	 WZFl/F57UYhljEeReShocPbwnFI7D9TgTfJrd7Uk3MHN5UeOgDUjR8wjY4gBkOL0s1E6+
	 dwtxlKhHYp/8T8AOoh86AMOboIycyWGLMraWDN71ERgnarmEwSl5ouxr8wZF0THOFPo6O
	 cjiH9WOhMA1NozmkgDEmhnGmprOie6BEl08x+ZiR+TdyQlQHCvljKrT3cti9fkmSsIiI7
	 1KNv2pIG5hFqcZjcBzC6Y/53lSg3v8IY6hPiAAYrhv2ihQ/STZQizIcW2xF2nfJX4xw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797082958;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=4uYqEhJ9X2Ww8yiovRuc2mw3sVpVIZlIeK/VKJNuvQo=;
	b=z1dm8FcLXfS+iA7MLRV9QXOcAEPK5FA6ULbM2a7JR52kd7deUkC4vth42oDkDsxauJtp
	 kVncMw1osY9CBxuSFpyDsm+ONJ6D9Q+nCKtkjk73fzOpMi7zTFQX0gxdDG2zed1J7VmlP
	 KqXHo/BzVaFoa+jm82vHuxCx9RngY2TbCjlmddSisLnBiNJDPJtfXhKuz6U/5NOHfQ/Yk
	 IlVzog5PbGwu/1rlitAhut7cS5UZTMZWgJZWRXCZq3hTPCMD/8UJb4k71MDU3B3kWfWcF
	 /xM2aFafRPbIKBOMUKyUROCjt2ag/2Cg1/z6VFNQ1xfQEXAaSPdoKOWJudN9130eMuQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TIvhNRg2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA24C60A2614;
	Sat, 12 Dec 2026 13:42:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TIvhNRg2
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797082957;
	b=TWstfrCIjN5l4vCvF88WrZijJvVusloNlsXzFQ9UkkNYq0IQcdgRUXADYMzeDVzDv7Y7
	 0chGboWbDG2dIciCCV2nN3vRmio3bUqlECfaGYSIoWGH4sCixHDLeaBU5lcqly7Yop5ev
	 D0C34AOht/9GXsG9h1IhkXvTFXP70umNrXiS37tUeaD0/qYt0jk61/za8/lgw8LMvQFpG
	 V9tV2/KqYDgJkqtM55Hbcqs4iFdN5Du35pws08yWMGkSxAyUlQfPGYu+cjaT4q2dqGuQ2
	 BglUfGmVV1phXNv1pJbE23j9Rnk8nbImfNtS6pXA3UGS1568V7TRQiOI+jr6AMkKjpg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797082957;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=4uYqEhJ9X2Ww8yiovRuc2mw3sVpVIZlIeK/VKJNuvQo=;
	b=Gi5XYZhZEbSW0RduP5YJunaUTzjDuQLJsQ2JOj/KIfCQsCje9XUa0ytGk0gGxPRQlYHK
	 Nr/VtISjAQ5s3kF9ejk1H0GdXAVtbDjGjnGnJ0zempeQVrkCNkyXl4YwlieWPnuRVancN
	 dwaukYtUOiccgBtT58nuK3+3VjCsZbOYSNnMXZmLx8kFK9fW1JFnVi4oD1t8rV76awPDc
	 jPEvoGkzGiyuG7yalxT7jKIfGiNME2N+qX56JYMUDR+FEHCkZOKKtZ6CeWU1E0K1eX1sA
	 atXOUEkGLWVo9Y3jSpHG+6iIVqQLNz0AndYondwmpLWpTyFIH9J0vPgAodGza+K7erw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 687B61F01572;
	Sat, 12 Dec 2026 13:42:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797082957;
	bh=4uYqEhJ9X2Ww8yiovRuc2mw3sVpVIZlIeK/VKJNuvQo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=TIvhNRg2iqWONUKyza2E/80X+PkmRkx+1l9rRjlGsf7X+bbBy+3vfg4ayMV9MaeyA
	 fC5ijyV7BIkDjxJvKau7M9+PxwnOwH75KoXkBWTkBMyly8Br31IUzONMGkNeW6e8IH
	 3vxirns36E8Ecrg26c+YoXYzKkJD6VImHd6x719Uho4Zgu98LI56cCFnXEMGL0Ghgj
	 DQwIrDkcsS47WewM3ESgWUQbf3OkIMxdYcuScK7CI5nqsn7XsZop1rUgzFhr01vd6A
	 JeaKnkBSHm+jg28FkO8FjE3tIh9hJEpJnfBh+RxQn3gFw+RX6tMripm0cYApcyo9NL
	 bu1HvFPVGKeHw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9DA2652ECE;
	Sat, 12 Dec 2026 13:42:33 +0000 (UTC)
From: Joonho Lee via B4 Relay <devnull+mynameisjune111.gmail.com@kernel.org>
Date: Sat, 12 Dec 2026 22:42:21 +0900
Subject: [PATCH v35 12/16] docs: describe virtio-sound capture options
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261212-fix-virtio-snd-recovery-final-v35-12-01f61ec0cdbd@gmail.com>
References: <20261212-fix-virtio-snd-recovery-final-v35-0-01f61ec0cdbd@gmail.com>
In-Reply-To: <20261212-fix-virtio-snd-recovery-final-v35-0-01f61ec0cdbd@gmail.com>
To: linux-sound@vger.kernel.org, 
 Anton Yakovlev <anton.yakovlev@opensynergy.com>, 
 Matias Ezequiel Vara Larsen <mvaralar@redhat.com>
Cc: tiwai@suse.com, perex@perex.cz, mst@redhat.com, 
 virtualization@lists.linux.dev, linux-kernel@vger.kernel.org, 
 corbet@lwn.net, skhan@linuxfoundation.org, rdunlap@infradead.org, 
 linux-doc@vger.kernel.org, Takashi Iwai <tiwai@suse.de>, 
 Joonho Lee <mynameisjune111@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797082948; l=3366;
 i=mynameisjune111@gmail.com; s=default; h=from:subject:message-id;
 bh=C+SlOzvDJmDRqSEvUoW7znZ1BLHONcppdyvc9dGsKQA=;
 b=bDBHVkRMR4KL9I79b9t8LqvcCAz8PtWw6R8kgl7Aen7e5NIJGiEDIJhclL5reqc5CKao9lHTF
 jnnca0QPUUXAzfxYK1AStc9f5vtzHEgpVa0TjJigUxtuIlr/JFd1OAU
X-Developer-Key: i=mynameisjune111@gmail.com; a=ed25519;
 pk=wqkZdvfcC8g8fDi6f0Y58LlaXIo+ubf6Y/9Lr9yhshc=
X-Endpoint-Received: by B4 Relay for mynameisjune111@gmail.com/default with
 auth_id=1508
X-Original-From: Joonho Lee <mynameisjune111@gmail.com>
Reply-To: mynameisjune111@gmail.com
Content-Transfer-Encoding: 7bit

From: Joonho Lee <mynameisjune111@gmail.com>

Document request-owned capture in the ALSA configuration guide. Describe
`capture_packed_status` as default-off, reading a packed trailer after
returned data while the fixed status scatterlist remains the default.
Describe default-off `capture_pause_restart`: pause uses STOP and
RELEASE, then resume uses PREPARE and START; disabled mode uses STOP and
START while retaining the prepared stream.

Note that on MMU systems request buffers are vmalloc-backed and
page-rounded individually. They remain allocated from hw_params through
hw_free, and capture data is copied into the ALSA ring.

Signed-off-by: Joonho Lee <mynameisjune111@gmail.com>
---
 Documentation/admin-guide/kernel-parameters.txt | 14 ++++++++++++++
 Documentation/sound/alsa-configuration.rst      | 25 +++++++++++++++++++++++++
 2 files changed, 39 insertions(+)

diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentation/admin-guide/kernel-parameters.txt
index 62868c746..c8ceabfcf 100644
--- a/Documentation/admin-guide/kernel-parameters.txt
+++ b/Documentation/admin-guide/kernel-parameters.txt
@@ -8370,6 +8370,20 @@ Kernel parameters
 
 			Can be used multiple times for multiple devices.
 
+	virtio_snd.capture_packed_status= [HW,ALSA]
+			Read an explicitly enabled packed status trailer after
+			the returned capture data. The fixed status scatterlist is
+			used by default.
+			Format: <bool>
+			Default: false.
+
+	virtio_snd.capture_pause_restart= [HW,ALSA]
+			Stop and release the stream when pausing capture. On
+			resume, send PREPARE and START. If disabled, pause uses
+			STOP and START while retaining the prepared stream.
+			Format: <bool>
+			Default: false.
+
 	vga=		[BOOT,X86-32] Select a particular video mode
 			See Documentation/arch/x86/boot.rst and
 			Documentation/admin-guide/svga.rst.
diff --git a/Documentation/sound/alsa-configuration.rst b/Documentation/sound/alsa-configuration.rst
index 6a0af5423..6b8f9da24 100644
--- a/Documentation/sound/alsa-configuration.rst
+++ b/Documentation/sound/alsa-configuration.rst
@@ -2537,6 +2537,31 @@ midi_devs
 
 This module supports multiple cards.
 
+Module virtio-snd
+-----------------
+
+Virtio-sound capture receives data into a separate request buffer for each
+PCM period. The driver validates the responses and appends frame-aligned audio
+to the ALSA ring in request order. Valid short responses are retained. Empty
+responses are accepted only during bounded startup or for requests already in
+flight at STOP or PAUSE.
+
+capture_packed_status
+    Read an explicitly enabled packed status trailer after returned capture
+    data. The fixed status scatterlist is used by default.
+    (default = false)
+
+capture_pause_restart
+    Stop and release capture on pause. Resume with PREPARE and START. When
+    disabled, pause uses STOP and START while retaining the prepared stream.
+    (default = false)
+
+On MMU systems, the request buffers are vmalloc-backed and page-rounded
+individually. Allocator rounding can make total additional memory exceed the
+ALSA ring size, especially with small periods. The request buffers remain
+allocated from hw_params until hw_free.
+Captured audio is copied from each request buffer into the ALSA ring.
+
 Module snd-virtuoso
 -------------------
 

-- 
Git-157)


