Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796994522;
	b=p66N8P4K/ouxDvtOpYe0DImB3ocbsxfuWlqyVx3R4+wQIA6QzBWQC/dxWoGLTxDfZSZE
	 LJETGPTtNGbz8sB0QBS9h/SVqI9VCihtfZPLX8Gy6bQGjnQpRV1G5LaVqEfiZFidcl6Na
	 zFy1wm73D4yc7iKWByZ6fwS/cBuoC2QaPgSBu1vdxS4N84EV8qorDCORPuWyLFoXYBN0W
	 H/8dGaIw/KhmmogF7QUCwxPplEQp7Uj5e1JYV4D6famWvQhjM/9iEBnD/oGwEP7MN1afY
	 IhXitHKMDRxW4cSJFLz+YIFAzNRTEAMmC5X/Icx43EJ+1JlrlJdZrpG0NeYal6K0xKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796994522;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=y6mILI8BT+7cA6ONqhJgB4yLrS5Vf0jUANK254rovUg=;
	b=3qIF8/R8kJ5zNXvV7q1MiM8HdoIeIut3KWNXKfEx6Cw0vF5CVDZjidxpv9Tm4lT55xWJ
	 DrJp6LDzyEowed1VcboVqQNTW8FG+nwMZGct1cFKpkKYD0dMQYo2q/vHK09caRNF7Sd+W
	 w0U3ldHljXEgYC/0nHP3F3tA8WZZX08879g6kXN5wchhu5xvmWXPIgmr9sUu4CS/jQMG4
	 jdO6qYhHn1xFPWzR1ukMqlnZTATQmNLvZw3DmEzIuejneO8hjTju8b2IMmghDTTca52it
	 1rUvbqwUOu6jic95vzLilepI3vKKTkylq2yKBBDFkSda211/zy6ShdHGcPe3pGFbszA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lcsvl1EF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF382606A31D;
	Fri, 11 Dec 2026 13:08:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lcsvl1EF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9B83F1F0092B;
	Fri, 11 Dec 2026 13:08:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796994521;
	bh=y6mILI8BT+7cA6ONqhJgB4yLrS5Vf0jUANK254rovUg=;
	h=From:To:Cc:Subject:Date;
	b=Lcsvl1EFHEx6+1V51eN8SxasLEwMb/V4TjOMKzLCDhISX7aqQiZeBVX/4BQvJMPDD
	 CFg4N8oj5vg0jGlr4byaWggQuDUdAqMIUDtw29RJb9jb+mNY2oovh5yeNbhwvwQ5Zj
	 9RUWVCOPQHFmqyvwk5Mk55L4ga4JXR8faPGVK72UBGmbb2LQjz7HiPvdp2kdbfZ4FG
	 JaJcZkuR8qv979Sphwxzk7+7AHalZqNz7i/U2AOmsHipelPz4K2QLRztZ+IUiksLNS
	 FzjLu6GBguBmkk11bscVBNelwl/w7ydghctTFl+NuGJWFeCqzqtormPenM4DQ2fdLs
	 SPOx8BUCNsbgg==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org
Cc: linux-kernel@vger.kernel.org,
	=?UTF-8?q?C=C3=A1ssio=20Gabriel?= <cassiogabrielcontato@gmail.com>,
	"Michael S. Tsirkin" <mst@redhat.com>,
	Anton Yakovlev <anton.yakovlev@opensynergy.com>,
	Daniel Mack <zonque@gmail.com>,
	Greg Kroah-Hartman <gregkh@suse.de>,
	Jaroslav Kysela <perex@perex.cz>,
	Karsten Wiese <fzu@wemgehoertderstaat.de>,
	linux-sound@vger.kernel.org,
	Markus Grabner <line6@grabner-graz.at>,
	Matias Ezequiel Vara Larsen <mvaralar@redhat.com>,
	Matze Braun <MatzeBraun@gmx.de>,
	Ricard Wanderlof <ricard.wanderlof@axis.com>,
	Takashi Iwai <tiwai@suse.com>,
	virtualization@lists.linux.dev,
	William Light <wrl@illest.net>,
	YuanZhe Liu <25031212351@stu.xidian.edu.cn>,
	Zach Brown <zab@redhat.com>
Subject: [PATCH 00/11] ALSA: Fix USB, VirtIO, and PCI audio issues (batch 2)
Date: Fri, 11 Dec 2026 13:07:09 +0000
Message-ID: <20261211130835.3757133-1-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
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

This second ALSA batch fixes eleven bounds-checking, URB teardown,
message lifecycle, and buffer-management bugs across USB, VirtIO, and
PCI audio drivers.

Cc: "Cássio Gabriel" <cassiogabrielcontato@gmail.com>
Cc: "Michael S. Tsirkin" <mst@redhat.com>
Cc: Anton Yakovlev <anton.yakovlev@opensynergy.com>
Cc: Daniel Mack <zonque@gmail.com>
Cc: Greg Kroah-Hartman <gregkh@suse.de>
Cc: Jaroslav Kysela <perex@perex.cz>
Cc: Karsten Wiese <fzu@wemgehoertderstaat.de>
Cc: linux-sound@vger.kernel.org
Cc: Markus Grabner <line6@grabner-graz.at>
Cc: Matias Ezequiel Vara Larsen <mvaralar@redhat.com>
Cc: Matze Braun <MatzeBraun@gmx.de>
Cc: Ricard Wanderlof <ricard.wanderlof@axis.com>
Cc: Takashi Iwai <tiwai@suse.com>
Cc: virtualization@lists.linux.dev
Cc: William Light <wrl@illest.net>
Cc: YuanZhe Liu <25031212351@stu.xidian.edu.cn>
Cc: Zach Brown <zab@redhat.com>

Lee Jones (11):
  ALSA: line6: Drop oversized capture packets in handle_audio_in()
  ALSA: line6: Reset only the prepared stream under its spinlock
  ALSA: usx2y: Kill in04_urb before unlinking as04 sequence on
    disconnect
  ALSA: usb-us122l: Disallow writable mappings of read_size usb_stream
    pages
  ALSA: usb-us122l: Poison URBs during usb_stream_stop() to prevent
    resubmission
  ALSA: virtio: Constrain period_bytes to integer and bounds-check
    message index
  ALSA: virtio: Always refresh buffer_bytes and hw_ptr in
    virtsnd_pcm_prepare()
  ALSA: virtio: Synchronise message allocation and freeing with ack
    callbacks
  ALSA: usb-audio: Account for tx_length_quirk headers in playback URB
    bounds
  ALSA: caiaq: Publish cdev->input_dev only after
    input_register_device() succeeds
  ALSA: es1968: Guard against freeing mmapped buffers and clear runtime
    buffer

 sound/pci/es1968.c            | 16 +++++++++---
 sound/usb/caiaq/input.c       | 13 +++++++---
 sound/usb/endpoint.c          | 14 ++++++++--
 sound/usb/line6/capture.c     |  7 ++---
 sound/usb/line6/pcm.c         | 15 ++++-------
 sound/usb/line6/pcm.h         |  1 -
 sound/usb/pcm.c               |  6 +++--
 sound/usb/usx2y/us122l.c      |  2 ++
 sound/usb/usx2y/usb_stream.c  |  8 ++++--
 sound/usb/usx2y/usbusx2y.c    |  2 +-
 sound/virtio/virtio_pcm_msg.c | 48 ++++++++++++++++++++++++++---------
 sound/virtio/virtio_pcm_ops.c | 21 ++++++++++++---
 12 files changed, 110 insertions(+), 43 deletions(-)

-- 
2.56.1.987.g2ec0ab4260-goog

