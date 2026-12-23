Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798033623;
	b=hTKW7+eCyAKtjiNW+b0SRr2Wnrdpz9QUBT3jVwoax8Z+VjccNJgByY/7p3yQ9/skI39F
	 F/zjsufh6Ax8244MRKBJhQ/hOylnCTmbWx98MWRDPmAb67AGv7j5c/nt1aUx7XO+Igsz0
	 EQcDqYP8lQsimliLJfdKa6FeIeyivb37AKgOHePktRFqau1/1aFP+7fJ65ejYcjB3Y64j
	 bkl7jBC/r5uAEcbbOuQmfDI+DM1fvtp7KZOtmIitnyL+S6AZppv7nN2fi0XDwHtVRsPt7
	 /r+1vRpBEN/c9YhoN9rK1lLPrOfzxEASmdbj6kmVoJr8dwBq2iUx3ALKf/tzC3ll0BA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798033623;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=buS9v51M/esoDxSAW0QyMgX4BczablveV9vHRnAtasE=;
	b=WkkJqGmTKHyrVOucHEm090sG1VnBJ5kgK3zcvo9GK60ZNk2op+z2mxhhT6BqmXPTcP5o
	 xCA+kKB0A0LLgPnKPL9wMv0Ot0CXsMKfuY5ZkEYQxfA/SVNauIjwpmYSNNItxytyxziJi
	 OAZyFgnEdVkipHIVCtwtapzcOuqYeAYhZ4xYEui0Ykwf8ptmK+elroXEGNHUVzYcUuPhS
	 qEPu/oHwpr0fwphBZrWphkJLNYGk5yjDusqZ0dSe81FQUyN+4/jiDojJqkAc5dA56ct04
	 Ii2AR7EzB16xWNAIVDIH0RiRqEO7hL2NSZWDqZ7zo7diYHOaI0kj4jT1kCAPqtjZCzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WEsPBQZd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E8A5606A31A;
	Wed, 23 Dec 2026 13:47:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WEsPBQZd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0800A1F000D9;
	Wed, 23 Dec 2026 13:47:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798033622;
	bh=buS9v51M/esoDxSAW0QyMgX4BczablveV9vHRnAtasE=;
	h=From:To:Cc:Subject:Date;
	b=WEsPBQZdPIX7D5zpizl18c635jYUttSsgfZY2yJuFH5Clsze8MtdyrKJJvIfP/Atj
	 DT56C5W5ltnXnUOsVcqSHz3mdUP6J37VKOZech478+uhBU5IzzrU84U0UdE6IV0yM/
	 bDB/270hoUL7GSXF7Te2noAoMb8JZ/Bzi1I/kDFXEJ3R3zHbgVnlcxa81qYWYBltes
	 fPt96BYCjqA8Mzr7NDjHQKW0V2y/BvGceD9jgG31XU9ltn6lcQTlRf8cjFZhlkpWV0
	 5xW7ILTAsGDuuzwS1P2L+8xG66En9VYRyooaC57dMOhb3azvc1ODN0TEc287KHaLPx
	 RQRj/aNYEiErQ==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org
Cc: linux-kernel@vger.kernel.org,
	"Michael S. Tsirkin" <mst@redhat.com>,
	Anton Yakovlev <anton.yakovlev@opensynergy.com>,
	Eric Curtin <ericcurtin17@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	linux-sound@vger.kernel.org,
	Matias Ezequiel Vara Larsen <mvaralar@redhat.com>,
	Takashi Iwai <tiwai@suse.com>,
	Ting-Han Hou <ue081723@gmail.com>,
	virtualization@lists.linux.dev
Subject: [PATCH v3 0/3] ALSA: pcm / virtio: Synchronise non-atomic buffer ops and message lifetime
Date: Wed, 23 Dec 2026 13:46:30 +0000
Message-ID: <20261223134658.1910378-1-lee@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These issues were reported by Sashiko.

This series fixes races between non-atomic PCM buffer operations
(hw_params, hw_free, prepare) and drain/sync_ptr ioctls in the ALSA PCM
core, and synchronises VirtIO PCM message allocation, freeing, and
prepare resets with ack callbacks.

v2 => v3:
 - Rebase onto latest linux-next
 - ALSA: pcm (patch 2): acquire SND_PCM_BUFFER_ACQUIRE() before the
   optional SNDRV_PCM_SYNC_PTR_HWSYNC call across all four sync_ptr
   handlers and update the Fixes tag to commit a25684a95646 ("ALSA:
   memalloc: Support for non-contiguous page allocation")

v1 => v2:
 - Rebase onto latest linux-next
 - ALSA: pcm (patch 2): new patch protecting snd_pcm_sync_ptr() and all
   three compat sync_ptr ioctl handlers with SND_PCM_BUFFER_ACQUIRE() so
   concurrent sync_ptr ioctls cannot race with non-atomic hw_params /
   hw_free / prepare buffer operations
 - ALSA: virtio (patch 3): also move vss->msg_count = 0 and
   virtsnd_pcm_msg_reset(vss) inside vss->lock (with
   lockdep_assert_held() in virtsnd_pcm_msg_reset())

Cc: "Michael S. Tsirkin" <mst@redhat.com>
Cc: Anton Yakovlev <anton.yakovlev@opensynergy.com>
Cc: Eric Curtin <ericcurtin17@gmail.com>
Cc: Jaroslav Kysela <perex@perex.cz>
Cc: linux-sound@vger.kernel.org
Cc: Matias Ezequiel Vara Larsen <mvaralar@redhat.com>
Cc: Takashi Iwai <tiwai@suse.com>
Cc: Ting-Han Hou <ue081723@gmail.com>
Cc: virtualization@lists.linux.dev

Lee Jones (3):
  ALSA: pcm: Reject drain during non-atomic buffer operations
  ALSA: pcm: Protect sync_ptr ioctls with buffer access gate
  ALSA: virtio: Synchronise message allocation and freeing with ack
    callbacks

 sound/core/pcm_compat.c       |  8 ++++++
 sound/core/pcm_native.c       | 12 +++++++++
 sound/virtio/virtio_pcm_msg.c | 47 +++++++++++++++++++++++------------
 sound/virtio/virtio_pcm_ops.c | 27 +++++++++++++++-----
 4 files changed, 72 insertions(+), 22 deletions(-)

-- 
2.98.0.rc2.307.g244b56dba8-goog

