Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796610881;
	b=F90gC5MP4Y96r7QhBVimqzU0ikpdc2QE3uNHM6NuGXVUdDoDUDjLoyxO2D+fHAaUw4AK
	 2YzjgZXzbcVA/F2oUCesI7cKl5ubkPQBl/CMippEr+a6pFtYMpmSjAnxqvPElEe9mxNWa
	 x90BOiojVCoU0rP90wORwr0JiQ75DhMcQpODiE8IlhMmD4YCPKA0V6L4fJ5SfNmQV21vj
	 WfrdUx0uVjYQEK3Ft8N3nYFTpMQ847KHQu23MSJRRvt9WpxX19ALo702SFNFsKOl9AHf2
	 +LWSXSHJpCN/JyHIiusKiVMjsgYGY4W4AA8Mvw4qpQymPb1p4DwXwT0OotQF6Nl09Mg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796610881;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=q5yUgv1WGz4dVTsDWv28j5tRdbKvoIYQZh3oSC3tyG0=;
	b=yA7ykvtdEpXQs+/MI8eyBlxgXbF2lEea0/6PXmRhjXpeGQyyTKFERU/3ABTN/W+XgZ7v
	 lsccPj04Pxavk/dwLi3CZujBwZa9UBNwrY8u+24oa0Bp+BZHvNj44Ni3OdrVMVfIhyKwE
	 AetnIHLB3w02yrwGvfEyKiYckBrU27cHsYMYWWOw9tWPSCKyQqkE/xxiCqau6ojSznmZ7
	 3LLyLWSh/4No8br8PqPuV86j5goGKrPKZBQE25olpL0nk1DgqT8Iz4odCwdPv0VJ/meqm
	 cNHzixY6v4UzhVjtqBHKxL5gcVRUDET+NreGFRVcRThEcPCw+5gA6rQIpJ3ABnuakzQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fry+PJV0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFB24606A6B8;
	Mon,  7 Dec 2026 02:34:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fry+PJV0
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796610881;
	b=DxsXanMBoMUU3ddISkSBa5MAImZWNIAW8p+/SE5BjVaJ5B/9G9F0iDOgbtexI6wA0fkb
	 1IUllF+LxpBCxubdpvVnXGyvNn57Q/QRpXAVPMDgMPGsyiJbFGpyhIuj9Rn4gAilAxpZW
	 83Zl8EpsWq3zC3ex/CnO5WTgvLrZu3akW6oeZFaiPk6jXFVe3h1eBgQoiSI1wayzlJHUn
	 dDttFsRrybbLT06Er32ThlBlQjaZbuNFH7jUOAkyeq5bmvwshqQ/eyfPnSnj+oNniFl0h
	 P2f86Uy7MuMzATLJ/VjBqfzxnV85kZzsziExTEmCHzgG0AA5h5H2hgFIZvY15G4l89A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796610881;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=q5yUgv1WGz4dVTsDWv28j5tRdbKvoIYQZh3oSC3tyG0=;
	b=YCuL0DXabdH3Upwy4sun/WJMLRiXfPD5bb8BAvWvhI6xkG5wsqpK4GsIRGM2Oaj4O7/I
	 gcdsCewgccz7TnjZyYNDsnV9BOxtzlb0GaoBaIhMCfM3fpBcdqp0vD4YWrk9EFfrcbHZb
	 SNZ8zW7xop/L35de6uiwC/Afh1CjnVuTFESlGWyLQt93xMAU7bdCXsguhbdF6u7e5HKRQ
	 cwYQdyZTIZEuKo6uAU75VgfZssPt2Ohf12WekUDhVfv0VC6JbVcWE+MoqIzn0wbI+Nc3W
	 8u1N+d6kbxWeVj2btS7cYBLeJN9yJ/E40tiWATbQAqnB0nvj6xAqsjIDSBQorkVSbIA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id BC0FF1F00A10;
	Mon,  7 Dec 2026 02:34:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796610881;
	bh=q5yUgv1WGz4dVTsDWv28j5tRdbKvoIYQZh3oSC3tyG0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=fry+PJV0ZeR+oCQkyGZfmAxTwAigKuMjMudOrgthEU2KH4J7xsLc2RClX/Xa+1tOs
	 MDOPOaTdoBAe4+A6euxAPVsOQ7ZaXGTdNWTAvrgcIMyz/X0GtFf+Q4ihusGjzMLIKs
	 bNxBMjqdv/Ta9z+JwDfcKYcHzFKK25JMHl7b+hl3MdTxerVWlf8nSr3LJsskoLY/RU
	 o1q2BJlR5DtQHT25minRrUe3OXnP/mjdUsjQSmLdJQ/cj9ySwUnIqnmjF+8nPiQEkv
	 50r+YuuqBq8fgKyn2m9LXhsH/WnnmnhGG2B1hCGzXhuibYhNwM4PaLlgDNj+8VjQ7b
	 ZHS9f/vwuk6uA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4812150A86;
	Mon,  7 Dec 2026 02:34:38 +0000 (UTC)
From: Joonho Lee via B4 Relay <devnull+mynameisjune111.gmail.com@kernel.org>
Date: Mon, 07 Dec 2026 11:34:13 +0900
Subject: [PATCH v34 13/16] ALSA: virtio: reject invalid playback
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
Message-Id: <20261207-fix-virtio-snd-recovery-final-v34-13-819b5b30b259@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796610872; l=1404;
 i=mynameisjune111@gmail.com; s=default; h=from:subject:message-id;
 bh=KQK4ueU33EYkwAMJM1S1arQrvzOWij6X67TbEeobJI8=;
 b=sOEHFzTbFVusV5vWhovD32xh7Vh6JJ0Arw1JigBUJvIrvaxfBh/TDzbaInySU4uWFcWB6OST1
 3j6SzQ2s7OuAFZUhZhI9Qnb0A0AFhm9o2dqsTV+LM5KR6D09CXp3yNa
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
once, latch XRUN and schedule error delivery while preparation is
active. Keep malformed or failed transfers out of successful playback
byte accounting.

Assisted-by: LLM
Signed-off-by: Joonho Lee <mynameisjune111@gmail.com>
---
 sound/virtio/virtio_pcm_msg.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/sound/virtio/virtio_pcm_msg.c b/sound/virtio/virtio_pcm_msg.c
index 3dfc45d90f08c..9c67a8bf15f5e 100644
--- a/sound/virtio/virtio_pcm_msg.c
+++ b/sound/virtio/virtio_pcm_msg.c
@@ -1011,6 +1011,17 @@ static void virtsnd_pcm_msg_complete(struct virtio_pcm_msg *msg,
 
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


