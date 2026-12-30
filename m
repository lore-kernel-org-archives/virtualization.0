Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=140.211.166.136
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798641706;
	b=ObA3hh/cCCybj1qM6xF9ooXjxsQ7voPbO9whsxv5VCZH7WvKrmTio498OfXMpBvXu/nd
	 GRj2/JiRcmpJYGVd0gAAudajVYolSjUBSx2smPxAB++wEnRAJhMJSYXIqBdHZ5wvS3n2N
	 hzpc/bjwXDiTmYO3ECIz1gW5Onj7/icwD5DZSE+NgY+01jtPRV3oadw5UCXPK5X7KireR
	 9n4VEqkpjiI6Y83lcY9X5EGrh4JIxMkChpNtiZGeC45O7PkL1pdqDoLZpwKLHLW895V1f
	 zzImnrtWiOm5Gmj7aLCoANdIvjhDsZxbMRteMFicJKkAl1dytaEMbsCtwkTaE6bdZWA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798641706;
	h=Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:X-MC-Unique:X-Mimecast-MFC-AGG-ID:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:MIME-Version:X-Mutt-Fcc:X-Mimecast-Spam-Score:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Type:
	 Content-Disposition;
	bh=QIZT3SekrWHe3pGR0rXEBmBBaZaAzVxO4WOzckdQJcQ=;
	b=w3S2hcV0CMRhOIZHjqEUaUGYXs0q3FHl0Z2LU1gBY9gQPf8CuRRhTmvwkb9X8uslc9cr
	 CyapVbpRPes6KWj61f8W9cf63Knu7uy8lct+JdDO9SFyTK7wnj/Oi8q7MzWzM46osJwAJ
	 QtP0t3qzYX4UHJqmEcv94O5pwUmmhtmCHe8FfEc3xTB68tLJBuHZCaeO9lHeNLS2mxQ3L
	 5CMJMRVhwJk8ueXoMKvzHGSP8W09st0J4WwjX2nknk3NYyxtWNeanS0k7Ncy5WKvkNE3h
	 qtBybALVaNH9++r9U6YTeoW1hXmxvzS2EsmbQLu0Gsg6Q+k0TdFXg5Jqsm+50L+nsiQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=RibfMgKN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=140.211.166.136
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B025606A31F
	for <virtualization@lists.linux-foundation.org>; Wed, 30 Dec 2026 14:41:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=RibfMgKN
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id A93B8606BF
	for <virtualization@lists.linux-foundation.org>; Wed, 30 Dec 2026 14:41:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
X-Spam-Flag: NO
X-Spam-Score: -2.05
X-Spam-Level:
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 04dcFe8Ro5ZP for <virtualization@lists.linux-foundation.org>;
 Wed, 30 Dec 2026 14:41:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org D9C5160678
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798641704;
	b=TiVNVjN17/J/CcyUzQiBskJq0+ZyTHVzdfw1hycCs1MjXk9SQcHzwx6HExboK5T6fR01
	 DW5JAsTz6oRJYm4/1WjiLSLsqmbWAd1idmy4pcjQG1OYlgM8Fgj23ohiA4+QeAoggswU/
	 c6rqaNwHTQfRpJJFpp10t4S5rk0zZOBXxY6gwOIDGHs6fJIllLmbZOtJjkuz+wkxHDema
	 BeQ1Sq7KwToFGCw3yTWpt1nAsDtbJoLoDpTVo5/oyR9PuUQDgq0W5LnVFA/9FLf+7hgrK
	 5TUGxHx+wWdQC35TgUtrmAgEMmdQSjpa2eJ6guOVqLpkcez4hIQtbMB8aQK3mQj8d9A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798641704;
	h=Received-SPF:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:MIME-Version:
	 X-Mutt-Fcc:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Disposition;
	bh=QIZT3SekrWHe3pGR0rXEBmBBaZaAzVxO4WOzckdQJcQ=;
	b=WDcgSdcB/5SFN1Y8GJY3OMQcL78lDB2U/FfUmAOlnuzxVTa+dLlVUdKgNEmXB1wkd4n+
	 o7AcI0oWkJXQvyJ6z2W6c9fQh8XsjnuFYjk2rVUjervuTiV6oSPPLNxtLT9eMo5aKaW1X
	 l02nqa0rBn8y6Poo7D7pkkKxG/Nf+vXQqLMUJA1HX+5pgJwbNWREWS3205uBF/Wl2QRNJ
	 k3+yMybJA4CmEUGBmDcUItrtjZ01LlQpENU03f5DIKfawY5AqQxuOn4UH846hpyTqLX50
	 ATVVY/jz3zeErcG1w0cSGca7c/6BPVi43D9ulSmARMpb5y6GbSPrbZvL15nU8JmAf/Q==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=RibfMgKN;
	arc=none smtp.remote-ip=170.10.133.124
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=170.10.133.124; helo=us-smtp-delivery-124.mimecast.com; envelope-from=mst@redhat.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp3.osuosl.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=RibfMgKN
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	by smtp3.osuosl.org (Postfix) with ESMTPS id D9C5160678
	for <virtualization@lists.linux-foundation.org>; Wed, 30 Dec 2026 14:41:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798641701;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type;
	bh=QIZT3SekrWHe3pGR0rXEBmBBaZaAzVxO4WOzckdQJcQ=;
	b=RibfMgKNvRGKdy6MatcoPIJ/+ufZpC+ikkt1QyyxBNg9v93pWXNFOvf1enNhKkPVZ37ybv
	MufKWLm180GTr77VXBeUoUCjvT3WmPXdhKr63ca1ceX2kQAt28uBt0nsaCd5YBFeMG7lGA
	QX9ikd+Gdd4BD/A3wmO5rlgOAo/4ClI=
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com
 [209.85.221.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-418-iz5hhkVzOzO0ZuXS6qxv1Q-1; Wed, 30 Dec 2026 14:41:36 +0000
X-MC-Unique: iz5hhkVzOzO0ZuXS6qxv1Q-1
X-Mimecast-MFC-AGG-ID: iz5hhkVzOzO0ZuXS6qxv1Q_1798641695
Received: by mail-wr1-f69.google.com with SMTP id ffacd0b85a97d-4eff2e378c6so4542407f8f.0
        for <virtualization@lists.linux-foundation.org>; Wed, 30 Dec 2026 06:41:36 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798641695; x=1799246495;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QIZT3SekrWHe3pGR0rXEBmBBaZaAzVxO4WOzckdQJcQ=;
        b=bX/RVpchZQu6F3OWMci0opC2ZMRD3M3nztRSvIQu+URWtuATrvBBkl7WOHEb3Lfssn
         hKoca1QbslGSdmJ8STMUuC59St8S0aR0UoXWFxmtDcTORxnFK4xVX6XLPqtiFb4h4jqK
         vFtFD+XjfwulGmy/uzBBx5+SbNrlRaHo0aIa6W2lHQD39/alvNFhUuXESH4nxHQkFFce
         WsDxzopqQGQgTEuGMev4VPyD8MHc4eZzGtp3hQAOR5hhYOHlp/jAtmOGlYzQ9w38YsQG
         8j783BTk9sfa289OZOVwzMeHCPKW7ZYrviuIlubi91SJcmSXHbKW0um1gpQYERl4fpcL
         M8jg==
X-Forwarded-Encrypted: i=1; AL+hErH9QfNuS050Ubs/IPsjxEL7Whuz3YA2DHhb8zT1X8Mvuj5x3qHSC770zHNWNni3s7bxI9ObA7uf5HOoE3bFmA==@lists.linux-foundation.org
X-Gm-Message-State: AB4q+uEO9Sz293JPfBwni/RFxFhb6CaAmMDpcVBMN0RPl0iAygCiHs+H
	L12BlQL2psJipCoszZQFH6r6Qks6jZndhPZIpPKlTT6CLzmKBUaOBYY+dQ72AJlmzRklQwv9IBG
	JTxlZPJ/bBDgpRu/BwjRCcoJbZ3et9HJbgEVSkImBjqYXuVcnSr+SJPzbCx9HNo1tclsguY5En8
	O19+rJlRs=
X-Gm-Gg: AZFdTZeM1ucV+BtSn05upZhShmBIVXJmtW4UG0Lp8amox0R2qQq2H/ZXHwdZTRznbD7
	Bg1R2MN4YoLb+8/SdmrFPlG8lsMp+mePIi07r5gDSMSCvvc0GWn4YCVfk1vN/q4vyuMGw8XfOhc
	Va4Qpb+N0HPuIc6yaQldlOkOZ74V5rw/z8TfXueNmxyifWVdLpkh53jSw9QeBbUbu8Q4eEicuuJ
	bXn+K6O5gMW8PZM5ikrnH9U9yvlthV0XO2t1FFJHVBtcRtT+Msundp1ZauzbOO3wtzwmyODK5N/
	RdKrbJ7yqRTUx/VoXFDjED9W7K8LF9xmhJEo65vxFBGLf0cFPNyauAPH0yhU0YHq5ld+YfXba0g
	qgVS8BR/BDyoeAu1VYGmgnBwK057MQfPt3WE0uc/r8ulU9gv+0f6u
X-Received: by 2002:a05:6000:200f:b0:4ec:a5aa:87f2 with SMTP id ffacd0b85a97d-4f14f74de26mr32723641f8f.17.1798641694871;
        Wed, 30 Dec 2026 06:41:34 -0800 (PST)
X-Received: by 2002:a05:6000:200f:b0:4ec:a5aa:87f2 with SMTP id ffacd0b85a97d-4f14f74de26mr32723585f8f.17.1798641694248;
        Wed, 30 Dec 2026 06:41:34 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:1401:eb00:f6ac:f9d1:6f57:bfe])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f135d086desm50185853f8f.32.2026.12.30.06.41.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 06:41:33 -0800 (PST)
Date: Wed, 30 Dec 2026 09:41:31 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: kvm@vger.kernel.org, virtualization@lists.linux-foundation.org,
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
	bobbyeshleman@meta.com, cuitao@kylinos.cn, flyingpenghao@gmail.com,
	flyingpeng@tencent.com, mst@redhat.com, oss.patchbox@gmail.com,
	physicalmtea@gmail.com, pulpannie@gmail.com, stable@vger.kernel.org,
	stjepan.poljak@gmail.com, yangguikun19@qq.com,
	yhlee@isslab.korea.ac.kr
Subject: [GIT PULL] vhost,virtio: fixes, memcg accounting
Message-ID: <20261230094131-mutt-send-email-mst@kernel.org>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Mutt-Fcc: =sent
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: ntrhf3t4uyzqnAY9DhblHkF58JrPSvcEfHhPQ9y8iw8_1798641695
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

The following changes since commit 87b69755cfd30f028f8f8822a7f1ea88036f7d88:

  Linux 7.4 (2026-12-20 12:38:16 -0800)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/mst/vhost.git tags/for_linus

for you to fetch changes up to 0951f79f835e75d03762da1576904f139428b098:

  virtio_blk: validate zone append sector from device (2026-12-28 05:27:12 -0500)

----------------------------------------------------------------
vhost,virtio: fixes, memcg accounting

We now correctly account the vhost kernel memory allocations to memcg,
which is the right thing to do, but of course there's always a
small risk of some misconfigured userspace somewhere breaking.

Besides, just a bunch of small fixes all over the place.  Nothing stands
out much.

Testing a bunch more.

Signed-off-by: Michael S. Tsirkin <mst@redhat.com>

----------------------------------------------------------------
Guikun Yang (1):
      vhost/net: initialize the whole negotiated RX vnet header

Hyokyung Kim (1):
      virtio_blk: validate zone append sector from device

Jia Jia (1):
      virtio: console: fix use-after-free after failed restore

Peng Hao (2):
      vhost-net: free the zerocopy ubufs reference when a vq is reset
      vhost-net: return the descriptors of a failed TX batch

Stjepan Poljak (1):
      virtio: Remove debugfs entries when device_add() fails

Tao Cui (1):
      vhost: account the per-device kernel allocations to memcg

Yehyeong Lee (1):
      iommu/virtio: bound the probe-property walk to the probe buffer

Yuho Choi (1):
      vhost-scsi: do not validate vrings during endpoint teardown

 drivers/block/virtio_blk.c    | 65 +++++++++++++++++++++++++++++++++----------
 drivers/char/virtio_console.c | 50 +++++++++++++++++++++++++++------
 drivers/iommu/virtio-iommu.c  | 13 +++++----
 drivers/vhost/net.c           | 35 +++++++++++++++++------
 drivers/vhost/scsi.c          | 32 ++++++++++-----------
 drivers/vhost/vdpa.c          | 14 ++++++----
 drivers/virtio/virtio.c       |  5 ++--
 7 files changed, 151 insertions(+), 63 deletions(-)

