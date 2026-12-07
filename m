Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796610882;
	b=uxxrPqAO+bDWGeJ0p/fDAYUrXRHJxsls3FCa9OUwpdbIV3q7OsmsLQf+LwT3k2OnlTz+
	 EwyKoJf6qBKl3xfXnSUPJMdscikGhS7E8xcYl7LnrwDX3NN4QarFPruM3NsrJHUM2VjgS
	 0MjJnI5w98sS4dq/ooEJsRheqDWB1sj/gTJ2jqGChcJjYgB+vLf+B85odXgwrPA3cpWog
	 FIzuvvX8mfA2WQDSA8ZmlEuKsKl7C+rz66ns644O5L0XNuy8EBWZU8uuMJxE1RTjMRbjz
	 OZvhMUN5sxtPiiZYyV+zdPyWFknGID+uy6+75VxXZDKzNr+OGrCtnKmvHD2vmORxItw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796610882;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=wgJkgsZDylkSBpHnZjAPi2GTGYinriH+zVdMyYIn3E0=;
	b=xPFpK9hlUbMtIQfFePGCYDS407qGKjDZmEBq5hRPYtNDthrKGvgl5+UFQ6WmCwzkCn1r
	 wBYS9d5CBLTGw7KSm2LVse5nUkWwj+KwZqiQKmcPSj9fLWzq7cLbHa1mYsC1UDLr4nbjl
	 /PNsVk6S9829RHeJNUgyjwKOwqZ21KraW8RmV+iz8ECbDq1K+eu9f2hHjbNiAco81nbU/
	 QhosbKq4HclXKg9rg+C2wuvN0Lvr1ru2Gbf0m5SVZm54o6mHzfquV0Nd+JxHgel2tHTVe
	 /1ZKCw0bKNDzj8JVV9d3qNV0lhuT8b3L2epLchlgeLUkiCuZN+xrF/+Sj/aNiw1GCOg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="mu+/Tvk7";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46998606A699;
	Mon,  7 Dec 2026 02:34:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mu+/Tvk7
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796610881;
	b=qcSZOCcHLJVQsVosaFHmgVCgdZ8wmGS/62aAWXKo14Jo8r8wCtSg5RKUfOBlqHF/Kk9Q
	 9DHXCN7uAEjfoVF/ojXt1KMszqwfXir/fKIaNVaw77M97hM7YRTgXwA75XHKZAyTWphas
	 aqBRp9IJPApdamL+imsCG9ugBN/cm3iJ0VLZZdcC3Mzf/g1fEPm7Cw6iIgUaVkE2xLS9k
	 yxwT9Huwtkk3Z5jLWRd8SwAVzqZW1z0CXla7hsooPLApM58G5rEgyqW/91fcJDSjIiSVr
	 OBaiBCJzhLdvFyB/RNatf6dEgBo8hywK9SahyHRHMNx/kJkoum4/TE4/HSCRRsQActw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796610881;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=wgJkgsZDylkSBpHnZjAPi2GTGYinriH+zVdMyYIn3E0=;
	b=m7UaCGUhIz6aEw9iEQsfNyR2Mz6fSrywWZaF+tSj9ECRwT/eBEYxTyLAeiuqgjXt+MhU
	 eyMAmbAlkmSwWgx7VkIFEv7iDzFYxYMNQ5DN8r4461OZpWfk4MSAPCSRwlUlG9brM79Op
	 9HIDTAhScrT4d83gZXozrAKX6jketpHAlizn3g6ZkkRKYc6mBvTGE1qWUNXyMhvn/vRJZ
	 j309mM5ADpT8KWcmbZ0xY3Hdd9uR4zRITJ0vvi7+298Ad2hN9tCommVdZD2FiT7kwW4+A
	 7KKI+SbEWeIgStBR2YXwG7miRuh2i3NIokU8n1vF6394Pxpgsw6Cgibx+7YJX4vEqxA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 646DA1F00A20;
	Mon,  7 Dec 2026 02:34:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796610881;
	bh=wgJkgsZDylkSBpHnZjAPi2GTGYinriH+zVdMyYIn3E0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=mu+/Tvk7iQxM1WM5qmIN6WhSLGVT4ustCZGz9wnU8oFOc7kJV3ur540oaVafhcce3
	 Kvb33SFRy495ZFvi3euFSQhx6yW/CWkBJGdyexzjrl4cggXnm4YimVPsBy91/PqT3t
	 Mos4X3IRptteg3fXNe4Z4kdXACeFHuWPoNbjGI8vqGbzcFbckD9k8TDKBBuqy7d9ai
	 hqQOBcZ3m6cwAx3ZuSvux9c6R9vdojZm1fdwGR6tfLT0u6qU8LAgGRhj8T/eQaJam9
	 HUeCYt7LV4knPXvm3071Sy0LoKc2gU2YsWZ9yPW3zBayxjOFJKmUc+fMtPysNgMRLf
	 kYWPXUHPOXXGg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1F5A850A82;
	Mon,  7 Dec 2026 02:34:38 +0000 (UTC)
From: Joonho Lee via B4 Relay <devnull+mynameisjune111.gmail.com@kernel.org>
Date: Mon, 07 Dec 2026 11:34:12 +0900
Subject: [PATCH v34 12/16] docs: describe virtio-sound capture options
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
Message-Id: <20261207-fix-virtio-snd-recovery-final-v34-12-819b5b30b259@gmail.com>
References: <20261207-fix-virtio-snd-recovery-final-v34-0-819b5b30b259@gmail.com>
In-Reply-To: <20261207-fix-virtio-snd-recovery-final-v34-0-819b5b30b259@gmail.com>
To: linux-sound@vger.kernel.org, 
 Anton Yakovlev <anton.yakovlev@opensynergy.com>, 
 Matias Ezequiel Vara Larsen <mvaralar@redhat.com>
Cc: tiwai@suse.com, perex@perex.cz, mst@redhat.com, 
 virtualization@lists.linux.dev, linux-kernel@vger.kernel.org, 
 corbet@lwn.net, skhan@linuxfoundation.org, rdunlap@infradead.org, 
 linux-doc@vger.kernel.org, Takashi Iwai <tiwai@suse.de>, 
 Joonho Lee <mynameisjune111@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796610871; l=3400;
 i=mynameisjune111@gmail.com; s=default; h=from:subject:message-id;
 bh=/4ZdkNBwSBzEDT1To/RPcL6rSmq5dRV9pBI/yYXwNdY=;
 b=jUZuNIGspGrWgqIwEsOziHrsa3vcKgBU8gh/fp7uNbfl0t0wJeMOKO6InlF6HM/Gaae3SUKgh
 kZqsNreYlUZBrGLyOECB866mGt/PGHlgZ8axWj2jK/mcKej1hOwxMP0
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

Assisted-by: LLM
Signed-off-by: Joonho Lee <mynameisjune111@gmail.com>
---
 Documentation/admin-guide/kernel-parameters.txt | 14 ++++++++++++++
 Documentation/sound/alsa-configuration.rst      | 25 +++++++++++++++++++++++++
 2 files changed, 39 insertions(+)

diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentation/admin-guide/kernel-parameters.txt
index 0b3c140babd94..8414c45081ee9 100644
--- a/Documentation/admin-guide/kernel-parameters.txt
+++ b/Documentation/admin-guide/kernel-parameters.txt
@@ -8374,6 +8374,20 @@ Kernel parameters
 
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
index 689eccf6a5921..0531a3e3129c3 100644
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


