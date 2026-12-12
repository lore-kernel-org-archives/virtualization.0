Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797082962;
	b=2zE6fp/0p8L1dtR7dz67yUa9hKC+I23UIamjvHJLxGwCK2tpTzjm79PN8h+qtmaNz9vE
	 kBYllZv+RvUe4qxpbyRvzCZghCw35RjXMW//n2hhiJs9EZHHSWPLZx6hWBGjfahgvhoYe
	 wGMF8cRUIC5xraDnRruiv/ZHOmEbEgjTaCV0wK0FxPQ8TrDSmOtqNQ6p629buGpp6vWxm
	 3m3Vg/IkPvdo0Pqq7SoXufWdO2eQIpKcCuU+4nhSrBFrb5VAlbBUxJghM9UnBI8nCo/Rs
	 TclsMvhd9RjYyy1UVz4ZfPtK/fP0m352kLMLF1t5QkuOx+XkrvoB2609i5WNhy/G69w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797082962;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=R3hTkcclHj7STKZpYG3MpJJJFz9+8/ZpRh81G3Sy/Kg=;
	b=QEl2EMZexYm+fvEWaf2GV70fxEKXUT5T+wcKS+PaeByXKicqXFhB3fiGDdltRlGcDEzX
	 oiAiWKjOQkHemM2O/oylWonOc6wiXC/0B6aHCLI+CWNQPQra/7xnotxW2ocbMOVo1Ikpa
	 7wC4kfUrOKcA2i/loHALHcjXo6pK6H0FjfCxmBtltTBS48R6TR4h33MN452KqQw/iebmN
	 4TmL0tPoxHyJI6JpThmIe17RQ/o9uTCl1c69ApsFpk9lH88HFqd4sauL5nnRHNBhJMOcj
	 hszw/vnugFoUhUN5Wk4LEysPrSz9TsQcKY7RQXfb6Ap+e5yvdU12SbQaVUTMRID2ckA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZuLLOSvC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D752B60A3833;
	Sat, 12 Dec 2026 13:42:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZuLLOSvC
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797082962;
	b=MW0GoHYLCHiyloidxwihDcgbsF0wjmk+Ex9gTgxm7NotlcN/DtXJYPFAbEXqi3XrELAL
	 nkXUBonlNm/v+Uv8Wr2+jgBKCH1jwFOvu5VLsz9dFdmiGnNVMvvNoBtKsskt3/kJHnIYW
	 ndIO6ByVXk+myZ1TYJF/MV3o3wKDuTPTJJ5y4GsQgbwMfX+TaCWehng3dRTlUokgj0Gdn
	 2C3ltzzDxPi0iLhk+Lo6bAYo98GT6shRAYF69LJXslERrhn07hXJioAHrJ6t6ALkiU4HC
	 BpguP/5oLhHr+eE3DYwStqJTrzyDfP2uJTmjiRXRDF8oDSIeaPWuSzw3W5ausHGQMLA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797082962;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=R3hTkcclHj7STKZpYG3MpJJJFz9+8/ZpRh81G3Sy/Kg=;
	b=RBi/G3/uPY2VC2TKlqco7Ao4e42Os0IfkUHTw3oGxxcLgH4YmYVp8olMb/7GBjxj3wwB
	 80rIhhqujP5RPQDAwMp19BvHyqYg9zJ/4fDFZMFLTpKAoCs2Te7jYZRgrYQLkivAPHp/j
	 roim2vptbC46UQfvqoEA5E1sankDIkVAo0v/cZleNjqLEEmPNLAuaXCAaio1jEMH00rh/
	 43KIebOK5mthv/AxHtIUNM4aj4dzeBhEsJiWneg3TS3mMSnhd94PhgikG3yvUEFh5iCC+
	 c7ngYxxer6N+1AtDtJtSazBS3AagcuHaWYRTjN83g77x20VZ3p6BZmqGlXbu0pzswJQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A6BCC1F01564;
	Sat, 12 Dec 2026 13:42:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797082962;
	bh=R3hTkcclHj7STKZpYG3MpJJJFz9+8/ZpRh81G3Sy/Kg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ZuLLOSvCUjp6LoaOMlwH+oosKQrQ3HZgBNSi5z52w0lVCuR0BTVMrSsMY0jqe8kQp
	 9v9X58kWTRRp+ravXF54o9st6Jas0fjtbF1gSCAT0GeSde++AADzS+AfNqnBCvAol/
	 NGKATqbf6r8inoVTmw4bkfQMkd49Ht3VpoIRBKH51J7crk04SFTuJyZKYr94ieWBSn
	 aqkafAHMz7PGe8VcOuG6ybYCGb26RqX+o1aOnEI70teB5Pnzd7wroBRiNAJTNhL5MB
	 MDB0EKKVGWEgjNw99+yLK2LuNwyJcZkRZhpZhspmkNlURWAcYOkT67Eeq6uwW0UhSD
	 kG01EKnOVxnFg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id CDBB952ED2;
	Sat, 12 Dec 2026 13:42:33 +0000 (UTC)
From: Joonho Lee via B4 Relay <devnull+mynameisjune111.gmail.com@kernel.org>
Date: Sat, 12 Dec 2026 22:42:22 +0900
Subject: [PATCH v35 13/16] ALSA: virtio: reject invalid playback
 completions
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
Message-Id: <20261212-fix-virtio-snd-recovery-final-v35-13-01f61ec0cdbd@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797082948; l=1454;
 i=mynameisjune111@gmail.com; s=default; h=from:subject:message-id;
 bh=YfD9c0W5HDZ7/rfvCn9gIYotda6O4eGu1PRI9k7ySq8=;
 b=Cm/rwvDuIkcIgx9uZl/9JhrHoL7dbtCfeQzepq9TMt7Npw+/DaZREuH3rq4nrVtZF1NrhZbin
 ZYpy7K6+RT8DO7mUusvGOTwvJRJ1TZp1zB90DXsg2RZ4InGgk6MWFbX
X-Developer-Key: i=mynameisjune111@gmail.com; a=ed25519;
 pk=wqkZdvfcC8g8fDi6f0Y58LlaXIo+ubf6Y/9Lr9yhshc=
X-Endpoint-Received: by B4 Relay for mynameisjune111@gmail.com/default with
 auth_id=1508
X-Original-From: Joonho Lee <mynameisjune111@gmail.com>
Reply-To: mynameisjune111@gmail.com
Content-Transfer-Encoding: 7bit

From: Joonho Lee <mynameisjune111@gmail.com>

A TX completion currently advances the hardware position even when the
used length is malformed or the device reports an error. Validate the
fixed status response before publishing progress. Retire the request
once and latch XRUN. Schedule error delivery only while the stream
is prepared and not preparing. Count bytes only for valid completions.

Fixes: f40a28679e0b ("ALSA: virtio: handling control and I/O messages for the PCM device")
Signed-off-by: Joonho Lee <mynameisjune111@gmail.com>
---
 sound/virtio/virtio_pcm_msg.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/sound/virtio/virtio_pcm_msg.c b/sound/virtio/virtio_pcm_msg.c
index 87c9002f1..d80c466b5 100644
--- a/sound/virtio/virtio_pcm_msg.c
+++ b/sound/virtio/virtio_pcm_msg.c
@@ -1152,6 +1152,17 @@ static void virtsnd_pcm_msg_complete(struct virtio_pcm_msg *msg,
 
 	/* Playback requests point directly at the ALSA ring. */
 	guard(spinlock)(&vss->lock);
+	if (written_bytes != sizeof(*msg->status) ||
+	    le32_to_cpu(msg->status->status) != VIRTIO_SND_S_OK) {
+		vss->xfer_xrun = true;
+		msg->length = 0;
+		vss->msg_count--;
+		if (!vss->msg_count)
+			wake_up_all(&vss->msg_empty);
+		if (vss->prepared && !vss->preparing)
+			virtsnd_pcm_schedule_period_elapsed(vss);
+		return;
+	}
 	completed_bytes = msg->length;
 	latency_bytes = le32_to_cpu(msg->status->latency_bytes);
 	vss->hw_ptr += completed_bytes;

-- 
Git-157)


