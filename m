Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797815620;
	b=3x3KKiHztVdtRQN/D1FBKrrQFX1yPvA/yDHJnkqJ3rS9HQAR7OwlLn6xD7r8BVh4cbAZ
	 U33CwDMFTs7wneB61P4bUAk34hVLC+FpAzLpXsNfBn6Mq4paTPjgu2Yr7RiRT9T6Dx904
	 HOQEZWbvoyUwzBbHppvVi7RMczFEALYoUrGbuD9oKFduzsfGAyVZTMUCiRE1FNyr+IEYO
	 Ci+FlpzH051ukDOjlG4BlqKFH9nl1RK0s6QpWlVMCKQh0qAa2CBotMozGKFfpBrEIs8K3
	 SxcYhI7XK7oztL9TA8NWoEhhRWbPUJKZRRmffEywHt8aPwcLHjmD4ZKmNjecmxplAGA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797815620;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=uhA/M2v5WWzqlS/0xZwsi3nXFHQVZOzHhEg0Xs0yCqI=;
	b=uNrb2DYWk92BxDSrm37TTHUoqXWV9lfzLSJ1VKvbciIq1PQ6tQwQyHFwQyQl11BNePgv
	 YEftwFYmwN5P3K+Q7naoaX8Y2fiGy1d8fpmvCzMkgkZN0qhzEuBBuIP+RnFH2Gr/VomgB
	 u/QWApWXGD9e1QepqkS6wAG6WlVvGy3CbqLZsZ2MGvmsqhIhi1yXKOVyMqBholtyvgGvC
	 I2ctus9ggsJhEnFO/rDojdpvjF2ZgQBzGljtXz0U1HKHRzZcW69A8pZw3z6/T6L/cv+yJ
	 ouM4sDzIx//HZQx8Ru36AQ/0K8nusvA76s1r+CtmPyMzROLJt9F52MlMkKBdeyArSzQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A24YkM5m;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0622D606A68B;
	Mon, 21 Dec 2026 01:13:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A24YkM5m
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797815619;
	b=W3ng68ftBLdgP3VfJt1MO5D1mJQxpOJgPrUSazrrwzf3bP+QdAdZw+0SZrAMUgTFkXFW
	 glS7peX3CBNHH7J+/U/e6BaidOKlKACLYDez3lIXuuvzcM/JMsz05CAopC7C1Ic+vRrTD
	 J0wiD/CYZiLz/aFYtFZ/eofmhIdQseuOB8Vlim++aq2021W3UxNb4YXrauLlvizROqNxk
	 EkjaJX5OHJe8AMy1fWJGrmyo/pNmUH/g6rz8OMfv04aIMSgjjd7l3RtEOELpKweSvbnk+
	 krIx0Wvrc/vnJ87h6E7RJYkDovigges4erR72nf2xQ6wRR7AarwTAcp/zzsDWrw4dLg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797815619;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=uhA/M2v5WWzqlS/0xZwsi3nXFHQVZOzHhEg0Xs0yCqI=;
	b=gzPUiiL8jLwv8LLdkdgjEE/a2rOtiJ/VCz5Oyuja9y4J4nGsQIPdov3YDWWre+VEbi1L
	 RjOzceRMb7AN0A+VoXXXxM/qhQTsY5QmNxLfJB34Va9UasTyVcWNAWNoIDzI6JtNI+4D6
	 Jz5zIQgiIRmj9jtQxQWgN/DsjSyJ2Dp5DWWkqHWg8LOSP25J6mDuDDVLOoc2PPY6618qQ
	 5YldzhCL5Y50StYZWoaxpzwtbWbYxa6U4TEsG2JzQ1LjC+GjaWta6fZZkXByI3/7PXKnG
	 Toj/+s1zdKDIK+3zJY6pi56xHBMcaek5eMHLP1UoIo/HVW2EBRiMXNfIHQWId3+868Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3B8391F000DA;
	Mon, 21 Dec 2026 01:13:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797815619;
	bh=uhA/M2v5WWzqlS/0xZwsi3nXFHQVZOzHhEg0Xs0yCqI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=A24YkM5mI3Bda2CAO3+DqdEBXxXS/h7kmoA9rlwOdzrA5I8d8BQcCp3sHhiSP4FOs
	 Rllhhpc2Ff1g/y90DI9xiESXpIeHvGQzlbc+CELO0VGMxFr+NGEt9c52GNSmsu075e
	 /JOV4s2yCkDlAZwD0FCPrgtATSFuDkL+0onMMuFt69RIV7D3RpB3JBbVFX5XtvtzIt
	 xo9NOBhVokcke+Nm8nAKwO0j1T2+jYFxmd3wqiL6Lqj4t2B5Mlx89tV6d0BZj2mwM6
	 Eb/ecUmY5gbMdIs+K8o60/nyke0dG7xmQ6gsRk0nQ1dyLLAR8CM2i8oud12C9OpS6D
	 jtBJpOj7XHwbA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B3A9A55EC7;
	Mon, 21 Dec 2026 01:13:36 +0000 (UTC)
From: Joonho Lee via B4 Relay <devnull+mynameisjune111.gmail.com@kernel.org>
Date: Mon, 21 Dec 2026 10:13:37 +0900
Subject: [PATCH v36 16/16] docs: describe virtio-sound capture and reset
 policies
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
Message-Id: <20261221-fix-virtio-snd-recovery-final-v36-16-7d78a4654466@gmail.com>
References: <20261221-fix-virtio-snd-recovery-final-v36-0-7d78a4654466@gmail.com>
In-Reply-To: <20261221-fix-virtio-snd-recovery-final-v36-0-7d78a4654466@gmail.com>
To: Takashi Iwai <tiwai@suse.com>
Cc: corbet@lwn.net, skhan@linuxfoundation.org, rdunlap@infradead.org, 
 perex@perex.cz, mst@redhat.com, jasowangio@gmail.com, eperezma@redhat.com, 
 xuanzhuo@linux.alibaba.com, anton.yakovlev@opensynergy.com, 
 linux-doc@vger.kernel.org, linux-sound@vger.kernel.org, 
 virtualization@lists.linux.dev, Joonho Lee <mynameisjune111@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797815610; l=4695;
 i=mynameisjune111@gmail.com; s=default; h=from:subject:message-id;
 bh=IXe/UHN4k0eN9s7AleIY9Srwd2+B4ijWo05StaYQBbA=;
 b=BqDaI37bnuJeXAQht+RO7PdKmF87ILNE32sMG38+m1PkifRC9xeBTtH464R1sIu450OKwPZoN
 qyMUr2HNodBA9zKtXq3PiN48C0PTecAJPvinlC1qCcVYiFcqWIFkXUa
X-Developer-Key: i=mynameisjune111@gmail.com; a=ed25519;
 pk=wqkZdvfcC8g8fDi6f0Y58LlaXIo+ubf6Y/9Lr9yhshc=
X-Endpoint-Received: by B4 Relay for mynameisjune111@gmail.com/default with
 auth_id=1508
X-Original-From: Joonho Lee <mynameisjune111@gmail.com>
Reply-To: mynameisjune111@gmail.com
Content-Transfer-Encoding: 7bit

From: Joonho Lee <mynameisjune111@gmail.com>

Document capture buffer ownership, short response layout, automatic
pause policy selection and the consequences of late control replies.
Explain when playback RESET can return EBUSY.

OpenAI Codex assisted with the implementation and commit message.

Signed-off-by: Joonho Lee <mynameisjune111@gmail.com>
---
 Documentation/admin-guide/kernel-parameters.txt | 14 ++++++++
 Documentation/sound/alsa-configuration.rst      | 48 +++++++++++++++++++++++++
 2 files changed, 62 insertions(+)

diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentation/admin-guide/kernel-parameters.txt
index 62868c746143922267e4a89494f928694a3798bc..185fafbefb085246dc3adc63761fa68cc855b125 100644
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
+			Use RELEASE on pause and PREPARE on resume when enabled.
+			Otherwise retain the prepared stream across STOP and START.
+			Format: <bool>
+			Default: enabled on Apple Virtualization.framework guests
+			and disabled elsewhere. Omit for automatic detection.
+
 	vga=		[BOOT,X86-32] Select a particular video mode
 			See Documentation/arch/x86/boot.rst and
 			Documentation/admin-guide/svga.rst.
diff --git a/Documentation/sound/alsa-configuration.rst b/Documentation/sound/alsa-configuration.rst
index 6a0af5423e4096ef51c786c384c1d94849b3ffa7..2d5146b0e712ba1e39550ced437687c7ac1348af 100644
--- a/Documentation/sound/alsa-configuration.rst
+++ b/Documentation/sound/alsa-configuration.rst
@@ -2537,6 +2537,54 @@ midi_devs
 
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
+    Enable this for backends that place the status immediately after the
+    returned audio in a partially filled capture request. The default
+    expects status in the final scatterlist entry. The layouts coincide
+    for full requests. A mismatch may only become visible when a backend
+    returns a short buffer during PAUSE or STOP. Select this independently
+    of the virtqueue ring format and the pause policy.
+    (default = false)
+
+capture_pause_restart
+    By default (-1), Apple Virtualization.framework guests release capture
+    on pause and issue PREPARE before restarting. Other guests retain the
+    prepared stream across STOP and START. Set 1 to force release and
+    reprepare or 0 to force STOP and START. The parameter reports the
+    configured policy. Omit it to select automatic detection.
+
+Each capture request uses separately allocated pages for its payload.
+The last page may be only partially used. Allocator rounding can make total
+additional memory exceed the ALSA ring size, especially with small periods.
+The request buffers remain
+allocated from hw_params until hw_free.
+Captured audio is copied from each request buffer into the ALSA ring.
+
+Playback RESET can return EBUSY while the device still owns submitted
+periods. Stop playback and wait for those requests to return before retrying.
+A linked RESET does not undo a reset already completed on an earlier member.
+
+A PCM control request that is not answered within ``msg_timeout_ms`` remains
+owned by the device. The driver sends no further PCM control request for that
+stream until the reply arrives. Trigger operations fail meanwhile. A timed-out
+request gets one additional wait window of four ``msg_timeout_ms`` intervals.
+The hw_params and prepare callbacks share the remaining time in this window.
+Open reports EBUSY while the reply is pending within the window and EIO after
+expiry. Teardown leaves unresolved requests to the transport. After a late
+reply, operations continue from the device state it reports.
+
+If the reply never arrives, the stream remains unavailable until the driver
+is rebound. The driver does not automatically reset the device.
+
 Module snd-virtuoso
 -------------------
 

-- 
Git-157)


