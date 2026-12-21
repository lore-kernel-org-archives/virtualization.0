Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797815618;
	b=x4I8A8pWi4PmITkVikubULGB2IUUgoGrN/5c03B2bSGOs6ZvcbQ3DjnWmBinpOM/EuLZ
	 lWvWE1Sre2ZsYHkYjDaBSZV4T1ODSYA1bXAdd/em3Ndc6BzXtd39am/oIPl2vXa89jiEG
	 AIJipc1mApKi8MrDjB24Ujl+CQnOYOm2G3BMhtCUHXfAuvm0OT9FegAk2J+1C3/dx/H+l
	 gAyVOs850HhsmVPco+MKo3sIEVHLRixE2d84cI3WpIq+ywXnMM5PmrRQm3Oh3whb4mQId
	 yq4ANIUYR1MFJsWTom+1ysV2eiR9IQlgSs1hB6iYmjp3UjYsIubQzac3HOxhnaddg0Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797815618;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=I1iYJWGpI8HIWHKlNRnrAh8pVSaVTJHwXcJZMe7BdJQ=;
	b=qm61CBTWqPzsxJnD0FWIm/mUzGaLLdhODOM5rYrtQqqukqPETJT4ebxKwShFssJ2PS56
	 CXO/qq6YHHZmBH5gtC9My35uUJR4YnNnpaEQbub9XsxcnuO1FwER+NeSQIdHfot9vVWre
	 tryaJNqvQPBFJGN+cngJr8qnDF/8SSlhvFfP6UJfald8SexSC+t3uz0ugwIN0PC7eP0bM
	 6h9fj1YyQE04xY/2EUgHHQ3SF8b21LdCrrevo2AfkSGR6Ex5ZqXoIeK9Yk8vmwbdqg+CL
	 uZRrSTVGHyZbU0h3KeXK+FAJELh3Yd+UC9tM9/hdBJFqYLHjBbE+TNH9f9gWGGXfImA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SclndRoP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22DEB606A33F;
	Mon, 21 Dec 2026 01:13:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SclndRoP
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797815618;
	b=y7wOfpwqdBplu1zzJYqBK7JF3ul6OGUBSToY83DfnJaMOCKj+z7QX1LuB+ljT3ULivx3
	 Wo5j3Wlx/VeKH8Bj7spySu5qKG/mi4V4nF66bwHKmuKQtfePvXHq41KTrJ18ekCgK+hkB
	 zQbKqiZYi+HJNZt2p4WAO6OZ3+agDnnfsIqRaHTePIGQY7ukvOOxOXtOpU08fxl3m04Lc
	 Up1paeCwdLHskojo5B2zuzxlof0P+e1i/oB64rcTLC2kQ3/dxhF3RZbmEZJ+KpDpn+/ru
	 kpw3jtxRpISH89jFb0JvC9P3EhowTRx5yF3wNeBfN/IrcIRcFG4w2w/7JUA0PqgY4Qw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797815618;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=I1iYJWGpI8HIWHKlNRnrAh8pVSaVTJHwXcJZMe7BdJQ=;
	b=TR9pR5V7QohFWBWl03swuJ60W+z9+TiXahIdsDBFvFEvRofVz7nKtnCXb5GxqUtd/4JC
	 FrfIOtukcAaKYsz+JAkdaoWc7ompT1Lax7ae8wf8T6jC/nxvCnwNCvwe6m2qsKruxwqLi
	 o3J8zjDPOeMnVOCUi6/InyMD+828EFMI216/La7aIibDUdZIjNB6n+dfKfocCIH7Ym8SP
	 rWMIeqXH8Q8//E0NOdiN2Fh0NfvxUdjgZUdCahdYbDC05zHm+72JdfqKxJaqjNImiaASC
	 BsSRBOgu//BPtyrMjYGCvX2+MnCa6caZiPdIx1esZMMrcM0hsTMJPWob7imNDSottSA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7FEBC1F000E4;
	Mon, 21 Dec 2026 01:13:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797815617;
	bh=I1iYJWGpI8HIWHKlNRnrAh8pVSaVTJHwXcJZMe7BdJQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=SclndRoPB0/lAF0D0Tz+cfuDJENdrOZyZNTvuBnjr7FDbm9kOjzOMeGPn6enmmCL5
	 btLdqr3Lu5+pX+7IrNX2R1gpGFi1bTKTczXU/I6oZinCyeNoTv/y56/DJQdZFjzDx+
	 V/63v5JaGxMxlblR46BwCWeSsRLFfmuoRTrE1Ou85aqJkanY9bJBakPQJmqMgsP4GL
	 oZjDK0xXtrwxABjyxnANjPuDxTVz4niLS+2BlBDEwTHT2ePigA5TdJe7Utqiz3LpuN
	 6kMjvLRXQHx/1j8NTeijW46fhONO67w+x7lYMM4busJxWQlFOqRlWNp09JSySTbgHe
	 GphOBmRr7EYTw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 064F355EBC;
	Mon, 21 Dec 2026 01:13:36 +0000 (UTC)
From: Joonho Lee via B4 Relay <devnull+mynameisjune111.gmail.com@kernel.org>
Date: Mon, 21 Dec 2026 10:13:34 +0900
Subject: [PATCH v36 13/16] ALSA: virtio: keep control timeouts finite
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
Message-Id: <20261221-fix-virtio-snd-recovery-final-v36-13-7d78a4654466@gmail.com>
References: <20261221-fix-virtio-snd-recovery-final-v36-0-7d78a4654466@gmail.com>
In-Reply-To: <20261221-fix-virtio-snd-recovery-final-v36-0-7d78a4654466@gmail.com>
To: Takashi Iwai <tiwai@suse.com>
Cc: corbet@lwn.net, skhan@linuxfoundation.org, rdunlap@infradead.org, 
 perex@perex.cz, mst@redhat.com, jasowangio@gmail.com, eperezma@redhat.com, 
 xuanzhuo@linux.alibaba.com, anton.yakovlev@opensynergy.com, 
 linux-doc@vger.kernel.org, linux-sound@vger.kernel.org, 
 virtualization@lists.linux.dev, Joonho Lee <mynameisjune111@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797815610; l=2484;
 i=mynameisjune111@gmail.com; s=default; h=from:subject:message-id;
 bh=y2nxsSlkyplpnLWqnUGBNieYdhiID3JlQcKHEe6RoA0=;
 b=4rEFs6x/eGuDkqJNGi9wOE+kSTKhwE3ZwOLFedrKdNrXzTH+rDlQquB+OWwPM2/Xwpk5G3hIB
 BE3BJIYjE9iCqwi00uLUiYGz8BQC6EVrG1FFqynvD9d3zM6PcRP9etF
X-Developer-Key: i=mynameisjune111@gmail.com; a=ed25519;
 pk=wqkZdvfcC8g8fDi6f0Y58LlaXIo+ubf6Y/9Lr9yhshc=
X-Endpoint-Received: by B4 Relay for mynameisjune111@gmail.com/default with
 auth_id=1508
X-Original-From: Joonho Lee <mynameisjune111@gmail.com>
Reply-To: mynameisjune111@gmail.com
Content-Transfer-Encoding: 7bit

From: Joonho Lee <mynameisjune111@gmail.com>

Clamp the millisecond input before conversion and cap the result at
MAX_JIFFY_OFFSET. This keeps a large module parameter below
MAX_SCHEDULE_TIMEOUT on 32-bit systems with HZ=1000.

OpenAI Codex assisted with the implementation and commit message.

Fixes: 9d45e514da88 ("ALSA: virtio: handling control messages")
Signed-off-by: Joonho Lee <mynameisjune111@gmail.com>
---
 sound/virtio/virtio_card.h    | 14 ++++++++++++++
 sound/virtio/virtio_ctl_msg.c |  4 ++--
 2 files changed, 16 insertions(+), 2 deletions(-)

diff --git a/sound/virtio/virtio_card.h b/sound/virtio/virtio_card.h
index a733fa684c863bff4b1ae5a74fdeb5a6f49a11f0..b88f17e33cd3ae7ae3769c437c326d14c0241140 100644
--- a/sound/virtio/virtio_card.h
+++ b/sound/virtio/virtio_card.h
@@ -86,6 +86,20 @@ struct virtio_snd {
 /* Message completion timeout in milliseconds (module parameter). */
 extern u32 virtsnd_msg_timeout_ms;
 
+/* msecs_to_jiffies() interprets values above INT_MAX as infinite. */
+static inline unsigned long virtsnd_timeout_jiffies(u64 ms)
+{
+	unsigned long ticks = msecs_to_jiffies(clamp_t(u64, ms, 1, INT_MAX));
+
+	return min_t(unsigned long, ticks, MAX_JIFFY_OFFSET);
+}
+
+static inline unsigned long virtsnd_control_timeout(void)
+{
+	return virtsnd_timeout_jiffies(READ_ONCE(virtsnd_msg_timeout_ms));
+}
+
+
 static inline struct virtio_snd_queue *
 virtsnd_control_queue(struct virtio_snd *snd)
 {
diff --git a/sound/virtio/virtio_ctl_msg.c b/sound/virtio/virtio_ctl_msg.c
index 07df43f923f55f7c371827e00aec44dac6db65de..6a1d036ee556cd6d7e7a6bd91b0a70ef3e676cb8 100644
--- a/sound/virtio/virtio_ctl_msg.c
+++ b/sound/virtio/virtio_ctl_msg.c
@@ -265,7 +265,7 @@ int virtsnd_ctl_msg_send(struct virtio_snd *snd, struct virtio_snd_msg *msg,
 {
 	struct virtio_device *vdev = snd->vdev;
 	struct virtio_snd_queue *queue = virtsnd_control_queue(snd);
-	unsigned int js = msecs_to_jiffies(virtsnd_msg_timeout_ms);
+	unsigned long js = virtsnd_control_timeout();
 	struct virtio_snd_hdr *request = virtsnd_ctl_msg_request(msg);
 	struct virtio_snd_hdr *response = virtsnd_ctl_msg_response(msg);
 	unsigned int nouts = 0;
@@ -273,7 +273,7 @@ int virtsnd_ctl_msg_send(struct virtio_snd *snd, struct virtio_snd_msg *msg,
 	struct scatterlist *psgs[4];
 	bool notify = false;
 	unsigned long flags;
-	int rc;
+	long rc;
 
 	virtsnd_ctl_msg_ref(msg);
 	/* This reference stays with the queue until completion or teardown. */

-- 
Git-157)


