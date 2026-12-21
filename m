Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797815615;
	b=vUIdJ/YJXkhYAiMMdjcG82Z/a1A2tniYMYb6V9i7W2Wf9KDchigu4oRC76BMYlWycrTe
	 e7EbVlXr2SF+/ArN8yLehQDP51qpz7o4BhTllWthyWJqz7kkBtH3tK3hrTRlNdMuWRsKa
	 oWkNIk3re4lSdokY7bDFQSHkyDVrAiVreXjaI5EqEbQGGN1x8CU5SKjbiLxKGE0arGnI9
	 B17bs1C/UQt5S8cMU0TjSIqrHO3Qfq/KWqpeknpdL7OtW2ULZhRQLj5N+ozYv5Monn8oN
	 SYBy4rVNBHf5YOgtjydxK5DhRm2NIF9THr2wX/NOGfiaPQJkNR6qu87WmvYAN28O4MA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797815615;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=9sGUQ2CUialZsNhCodO9WPLTfSYk5/ix4s0+VH8PQus=;
	b=nfavSI6Fd4QjLblRxnBPLMJMhqZt3meFfhtoXg9F0Ecr1FrhtAI+mCLr9fWMbyBWhv+z
	 2EnS2vTvHS47ZBNmPy28GNY1PdqxpQw/KAX8/ZXmdn1W3OFYcemQXd5bknEQbPbonNZVq
	 zNCjzK7yCpKKg4NMEhfSbul9SUq4YiV5YcCnLq91N0/HEaj892jFAar0S/jowsbnbzHaV
	 6pYLZhmjHOz3R/Dvcwz3qbgqsKyH6qohrp4yvL78l2scTwuQhRNPmtFuI1evmbulP87zp
	 121ijQntdc8gT49+YnatTYuldEUFRTCo6m9A/7oQuGx077Pg6r+JrEDmBwXpNmXXrjQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pc3DQsiG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86252606A697;
	Mon, 21 Dec 2026 01:13:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pc3DQsiG
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797815615;
	b=ANMlX+gsQTG9wbyjMD6Ygu8TMYjMS3croAugp82pccfaoRvN6DvUOxbEl+CBGGh993rd
	 uJylhLO99Y72/ReCCYKrvS0pA9f6oGLX1RnLAXTIVavm4RKTfYg+8h1OilADOizrBmcjm
	 +Duls77644eljs5CTuYcV/5oo4hqtvWq5dLP5xCrD6Ic3Qi8swpysG1ZgsLsHgp+1aOUB
	 vdQ0IM4zcvC+PXkxTcybXlawxHOeHk8LipUtRNv/plEjfNAgoXAIjDgyrpuupoAhcY/7F
	 fIRbLukCZgOgfQyv0DpgrrpuYPHtctXf04rIvgtCnrDUjCeOPbh12PY8BetmJuGRNMg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797815615;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=9sGUQ2CUialZsNhCodO9WPLTfSYk5/ix4s0+VH8PQus=;
	b=ZhcTM9a8t7zgcc7T5cFATLX310acNrMHTqw8e2z0B8azMS/tVtFL44m62VnCLWjaaVSp
	 SyR7Z+3W44YYjSmXTAKATqLQ7GiEnWNNaZu2FEQaZ3J/G+FqeD+JwZflhI1/bR52waZjl
	 GChLH1y4P9wPymyq1L/EP/Hq6HRRDwx7NZeKNCcjif3sI/dYmZ1n5Ky4YLXsdtCejf8IH
	 0n1QBbabCNYrMOnPp0QC8/96AJDXTYxgKtJeenDVjyrRbbJs02Wzz8jeIxlmf8Xos9Gi0
	 nQI41G7MpGkdpwEoZDqehlsie9ZZWSyDzQFLeq8dIi2mICRaETaqiWSNxOehpLsffrA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id CA6D91F000DB;
	Mon, 21 Dec 2026 01:13:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797815615;
	bh=9sGUQ2CUialZsNhCodO9WPLTfSYk5/ix4s0+VH8PQus=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Pc3DQsiGfXg+NMxg15VJxVNcPrNZu2+vSdyUo6XGXRvI+9zrvLNdcpjpXgLrl65lf
	 BxuRXW7vrwqkLV6L5OXZ5ZveJgaRsh9meo/rd38OIo6l2Oqv7r+6SAhkRC5VqukcLe
	 q56SQeUg6ZQk6E+ubUbyPk5rtlWW/uKHZl9fPTreYDQ5epmgfc8VTv3oEvnoCJTnO0
	 A4NTGbgUWbg5lzQyING5Cmz04pZiAMeReAnqalwUwHlV9bY2PavQLTzWDhG+ERr/Il
	 X1oTTwQVdXkGANAlPtM1brgabDJn5rUyW36C8z1+K1iKJj7qAP3qiSkcJrcC54B0y7
	 hTioBVrGwtEgg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5B9A855EA6;
	Mon, 21 Dec 2026 01:13:34 +0000 (UTC)
From: Joonho Lee via B4 Relay <devnull+mynameisjune111.gmail.com@kernel.org>
Date: Mon, 21 Dec 2026 10:13:27 +0900
Subject: [PATCH v36 06/16] ALSA: pcm: allow indirect playback to reuse a
 pointer snapshot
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
Message-Id: <20261221-fix-virtio-snd-recovery-final-v36-6-7d78a4654466@gmail.com>
References: <20261221-fix-virtio-snd-recovery-final-v36-0-7d78a4654466@gmail.com>
In-Reply-To: <20261221-fix-virtio-snd-recovery-final-v36-0-7d78a4654466@gmail.com>
To: Takashi Iwai <tiwai@suse.com>
Cc: corbet@lwn.net, skhan@linuxfoundation.org, rdunlap@infradead.org, 
 perex@perex.cz, mst@redhat.com, jasowangio@gmail.com, eperezma@redhat.com, 
 xuanzhuo@linux.alibaba.com, anton.yakovlev@opensynergy.com, 
 linux-doc@vger.kernel.org, linux-sound@vger.kernel.org, 
 virtualization@lists.linux.dev, Joonho Lee <mynameisjune111@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797815610; l=2276;
 i=mynameisjune111@gmail.com; s=default; h=from:subject:message-id;
 bh=GAjE40OAyLRCZW8wC3ZaFITaXlUtQHfzYHax7bhL210=;
 b=lZLHNeTdV3o0/Jpxukp2tpD/WKT5coYsSjX/eOafZ7/RILe7ssH880jXup9xbPPfn5BAcuPh9
 7Qy18YRBdolCq7npwimC5peTEt1y6/CKbddIdL3S9xRD9MJ4Y9Zg23k
X-Developer-Key: i=mynameisjune111@gmail.com; a=ed25519;
 pk=wqkZdvfcC8g8fDi6f0Y58LlaXIo+ubf6Y/9Lr9yhshc=
X-Endpoint-Received: by B4 Relay for mynameisjune111@gmail.com/default with
 auth_id=1508
X-Original-From: Joonho Lee <mynameisjune111@gmail.com>
Reply-To: mynameisjune111@gmail.com
Content-Transfer-Encoding: 7bit

From: Joonho Lee <mynameisjune111@gmail.com>

Let a driver refill data that was already accepted without consuming a
second application pointer update. Keep the existing helper as a
wrapper for current users.

OpenAI Codex assisted with the implementation and commit message.

Signed-off-by: Joonho Lee <mynameisjune111@gmail.com>
---
 include/sound/pcm-indirect.h | 24 +++++++++++++++++++-----
 1 file changed, 19 insertions(+), 5 deletions(-)

diff --git a/include/sound/pcm-indirect.h b/include/sound/pcm-indirect.h
index 98e06ea73b2bb6936300d6ba86646b2e55fd7284..ed73bf8ef42377b76be2f30ad6e8f04b5a27156c 100644
--- a/include/sound/pcm-indirect.h
+++ b/include/sound/pcm-indirect.h
@@ -28,15 +28,17 @@ typedef void (*snd_pcm_indirect_copy_t)(struct snd_pcm_substream *substream,
 					struct snd_pcm_indirect *rec, size_t bytes);
 
 /*
- * helper function for playback ack callback
+ * Playback transfer using a caller-supplied application pointer snapshot.
+ * Passing rec->appl_ptr refills previously accepted data without accepting
+ * additional application progress.
  */
 static inline int
-snd_pcm_indirect_playback_transfer(struct snd_pcm_substream *substream,
-				   struct snd_pcm_indirect *rec,
-				   snd_pcm_indirect_copy_t copy)
+snd_pcm_indirect_playback_transfer_appl_ptr(struct snd_pcm_substream *substream,
+					    struct snd_pcm_indirect *rec,
+					    snd_pcm_indirect_copy_t copy,
+					    snd_pcm_uframes_t appl_ptr)
 {
 	struct snd_pcm_runtime *runtime = substream->runtime;
-	snd_pcm_uframes_t appl_ptr = runtime->control->appl_ptr;
 	snd_pcm_sframes_t diff = appl_ptr - rec->appl_ptr;
 	int qsize;
 
@@ -74,6 +76,18 @@ snd_pcm_indirect_playback_transfer(struct snd_pcm_substream *substream,
 	return 0;
 }
 
+/* Preserve the application pointer sampling of the ordinary ACK helper. */
+static inline int
+snd_pcm_indirect_playback_transfer(struct snd_pcm_substream *substream,
+				   struct snd_pcm_indirect *rec,
+				   snd_pcm_indirect_copy_t copy)
+{
+	snd_pcm_uframes_t appl_ptr = substream->runtime->control->appl_ptr;
+
+	return snd_pcm_indirect_playback_transfer_appl_ptr(substream, rec, copy,
+							  appl_ptr);
+}
+
 /*
  * helper function for playback pointer callback
  * ptr = current byte pointer

-- 
Git-157)


