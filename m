Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797519146;
	b=RCAtXeuqx8qBp2mA0X9eT9kO42aVxB3l7WEpry4TY9khtM4HcnsrWG7YMHAADGWFVtz8
	 YVOTkQI2KVCGawpyzq7/snaZHscev4A9Dx5x/0XK5AjVmbRajdtXpuZm64rGcxG1keSy6
	 0AvZojmhtrcaH6MpCa5Lr52KZkOtlA1lsnjM/BcS43jwhdPxwRqvD1UFowzzUaPU/jcIz
	 2QrVTQiDfXp3eeJCoZRQDKuM9Ix+kNbIkGFzqOzkbo7+8vX6QU2vULKvpD+qM0+R156ZV
	 b6su7/cFytnlM1San4sVDV3RRw8kdMOzjeKLqjQOghGqJD6MkauGOXMSvcNwPB56w9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797519146;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=idDW6kHKepJAhevV2k9/8Uo71lhSd6/Jyuo+uqgeqfE=;
	b=ohaOicRipbbGjg/jhxzVm42p4n23KItvS4BMaah1i4sdAKZEW22sieODW5LBy1CF0Dhl
	 gmSYw5gRko+ukr+I9kMG8inUqeR9Vq0Uv557B/OWiF5O9i0c9a3W6ogLtgldu86krjUBC
	 7GFHqDlm3vlXHo9L4QJVotGDhUNYVSD+ewiPJSHJpPENMMwMzuRHpDSu6RsN/zGUAMwti
	 P/kQ1YEYibFBQ09tcdXk7hL8qUem8uS5IjVp0sCKrh9X5swugpiLygF7Ldmx8NB5ovByX
	 lNFK7eamOiWxEPPJmWAEyI29LI//ZQhWYr0qzH/DKO2XQ5vcKLXKg3DJkjZqInJhnWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QIWBhNOd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F4185606A31D;
	Thu, 17 Dec 2026 14:52:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QIWBhNOd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CED401F00936;
	Thu, 17 Dec 2026 14:52:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797519145;
	bh=idDW6kHKepJAhevV2k9/8Uo71lhSd6/Jyuo+uqgeqfE=;
	h=From:To:Cc:Subject:Date;
	b=QIWBhNOdMNDDcAWLGCW2O+Jo3V+lO3cH0KZWGzc9IHgQfFfq6d9t4S1sLt8U6jUfN
	 TEhjZ4/FFfcdE+NicYvmJCaTnqT6i71ApvR21dTWDok14rKFAmbAkf2EzkME7a0nRK
	 TZAn7VDXD56YB3T/Ms+CsOnwJoX2u7FhZG+88mVE79Hpod40yU0TW/hFR67WYnpwm/
	 xRtTvz0KKKEkNvT4A0GO6A1YS8R4LegCiIXqZtv54djnN9sYOMvcsD05m0FOF6Ux79
	 PefRkXbumE43sYvmOC0MdmxThHyFpKjEaAX7B/DfX3kqm3JPHbQM22lcKtHQ4Wb2Wa
	 6ClVUICKLzDbA==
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
Subject: [PATCH v2 0/3] ALSA: pcm / virtio: Synchronise non-atomic buffer ops and message lifetime
Date: Thu, 17 Dec 2026 14:51:53 +0000
Message-ID: <20261217145221.2956327-1-lee@kernel.org>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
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

This v2 series expands the original two-patch set to three patches by
also protecting the sync_ptr ioctls (native and compat) with the PCM
buffer access gate, and moves the virtio message queue reset inside
vss->lock.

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

 sound/core/pcm_compat.c       |  6 +++++
 sound/core/pcm_native.c       | 12 +++++++++
 sound/virtio/virtio_pcm_msg.c | 47 +++++++++++++++++++++++------------
 sound/virtio/virtio_pcm_ops.c | 27 +++++++++++++++-----
 4 files changed, 70 insertions(+), 22 deletions(-)

-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

