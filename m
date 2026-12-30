Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=140.211.166.138
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798667513;
	b=rbu+KDIGb7bzor2ZFykAvK/9BQ3hGHWf6Wmnu9K01Sw5GX3muMlCI4ITqEDrYJpqSpPx
	 IukveFYSH/x0Vx9KSHX8iAuZqBFMR3scmKRZW4+Loupj9D1UxRfLuaMHBQpIRLY/P6KWb
	 AMARm19PUODNgHnqQtN3Fze8e82jRG7GYcB69ZTKRvX7jHZlyn9NHxLZSXX5qzaaBYKYx
	 J3FCO5jb3GLo2kPbBNUE+rw99xtmOdgYpkbQqUastfjPAQTllqFC8qaMQ+mD2QIzUeYUE
	 NCBaZ1klaH0fW/vPkqDBpMQHcfrATlODLkL72vVX7bRK/Dosjqu+HyX7ucCp/y3YEsA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798667513;
	h=Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:X-MC-Unique:X-Mimecast-MFC-AGG-ID:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:MIME-Version:X-Mutt-Fcc:X-Mimecast-Spam-Score:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Type:
	 Content-Disposition;
	bh=9YJ6IzjDnXX4IEz+CCBlEWS4l3mEbNCJmT5G/9xc5cQ=;
	b=j4JBKqcpzFtPbpefsrPDaFJUVGKDkW8wl/46L1dsR3oRYmbwZW+8v4SndYUl6g2Iovij
	 OOdY9FZrh21aQV9yi+md1nU73Ytzfi5wtJ39M41G8eKq1AppdMVG+to8GCDyFo/b5RBSg
	 CjAZxyHQRmSP2biK6/ylx2kSvfMZT88poHwBFeGPacpe1Fzhzz2EW0LoL1aJXU8xYrkVB
	 RmQ2HOubmOwpexcoOAN6l4CZx+SUMAFi+omqvY58GWYkfEIKqf1wNu10h3YhGr/0U6xFC
	 R/2jHlOjDkkwpu/x5ayczXVV+gSOLlHa9XbTXqDrGrXOq/BzGEaWDy05y1mY+ChYH9w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=YxE4c7qQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=140.211.166.138
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCFA2606A685
	for <virtualization@lists.linux-foundation.org>; Wed, 30 Dec 2026 21:51:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=YxE4c7qQ
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 77AAE80B3C
	for <virtualization@lists.linux-foundation.org>; Wed, 30 Dec 2026 21:51:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
X-Spam-Flag: NO
X-Spam-Score: -3.04
X-Spam-Level:
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id AqS4d8HKejEy for <virtualization@lists.linux-foundation.org>;
 Wed, 30 Dec 2026 21:51:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org A31D8806C7
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798667511;
	b=YnJE5XYBW0eJWI4G2n9nT9peTzGUlAFb8m60D15ayqJC/auStU+423XZvShUHjkoY98Q
	 LQztM/iNeAar1me+eyDKVFJnNU7e86SCb8aqrUHWW/jvYpKDRY4zJGBdWQBa/kSe46YC3
	 QofmQKUZq5PFkeWDUEbtK3Xd50XYeB5px0m2bnYU/4U1qeMCPIdNbkBqdjuewJLj86XDA
	 sssbUmesO9V0RZy7feRbMwjsb710LD6ZGZYOYbou+m2pS8YOkmWNvTAKw/VBm4pfH8uG9
	 /KXLzS2iutwfcVPYC8YrOfaU8WKlr+eeb4A9SE9Lx2M5RJ2W3oWaGLKjcQSw2lLGGDw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798667511;
	h=Received-SPF:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:MIME-Version:
	 X-Mutt-Fcc:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Disposition;
	bh=9YJ6IzjDnXX4IEz+CCBlEWS4l3mEbNCJmT5G/9xc5cQ=;
	b=mXJXPECESNFzwQTI1PWzorpDRcsovSRILSUO+5L5IJYRorS+rDIxgaKibsG/0qCoTYkL
	 WUdJPOCISUIbHv63OWmMCTWbdXmnZOPbmk3bYwdWcPYswxGHU+nyN78DGykgruq1Dan2X
	 k3Z7c979ISDBi8EsVeFPUFnhK/oGB3hLrgAakU923Oe6u+g96z5u4wO4ygbEV7AJsx2HJ
	 COEmsISQFPWE5pY7v3n0Ofa0gIF7fygqRBPQ0rIK3Yowe6AQykUoDI5f3jMhl6Q/AE2r0
	 nHxzUtCAlEEiwa8OetaGH31gHrIBv2smjA9/7EHVK8ZbrQ+YFYQT6rjKMEirNB8EcUQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=YxE4c7qQ;
	arc=none smtp.remote-ip=170.10.129.124
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=170.10.129.124; helo=us-smtp-delivery-124.mimecast.com; envelope-from=mst@redhat.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp1.osuosl.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=YxE4c7qQ
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	by smtp1.osuosl.org (Postfix) with ESMTPS id A31D8806C7
	for <virtualization@lists.linux-foundation.org>; Wed, 30 Dec 2026 21:51:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798667507;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type;
	bh=9YJ6IzjDnXX4IEz+CCBlEWS4l3mEbNCJmT5G/9xc5cQ=;
	b=YxE4c7qQs+DunKO8pwbjW7duF/XpO3Hg52uyOwS0Efhzf737xmTim8Y3NLQjho1Z2qF7Sk
	cP9ucnygXQAHYw2GtgtTh0La2kqT7Zrc/BYD92+RENmeCmBWp0+Opg9nk7RSaoLPVEmgNr
	B7QWGDh0a/vtRhol/5ppZkwgL87TEbU=
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com
 [209.85.221.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-479-XDOqB0FDOou0VyLVLYbmJQ-1; Wed, 30 Dec 2026 21:51:44 +0000
X-MC-Unique: XDOqB0FDOou0VyLVLYbmJQ-1
X-Mimecast-MFC-AGG-ID: XDOqB0FDOou0VyLVLYbmJQ_1798667504
Received: by mail-wr1-f69.google.com with SMTP id ffacd0b85a97d-4ef3c128956so4206252f8f.0
        for <virtualization@lists.linux-foundation.org>; Wed, 30 Dec 2026 13:51:44 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798667503; x=1799272303;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9YJ6IzjDnXX4IEz+CCBlEWS4l3mEbNCJmT5G/9xc5cQ=;
        b=NImP4rpoDGLDvwqzKjKAbiB9Zaa5cQfM2F+p8V+QJu/XCaBvegZTXY3nFK+7prtGyn
         CkK7LDOaAHCw9VUeexs2Q/t5EOpPGzkCkG9pyozdwztpekZHHxrHgcE7JuXXoY5x2dzv
         R3WGP8IVujhCg+LQrZ7iWvM9lRBcz3yeJO1/rpUpeWxXN2MK4apyUTyrXaxGj6CRtMtD
         tOA5niClvEZMKLf4otyGHkEuL+Vr4USUo+7y+ctMm0jfaxzIDg0GgoMrUVkKl9JwM0OB
         jak72I3v82j/tvswH21UDrd1hvJLzrNJNeQ6vpvBUUcUDn/pEGSFOksm6JldPRP8LXlh
         7R3w==
X-Forwarded-Encrypted: i=1; AL+hErHwG2EybFkOtG1VsB7RxUJBWB0X7OgBxChmQzTbfX7FDbZ0fRmx/K7kDtWybZXveyAQCpAFa71r9JSs+yUlmA==@lists.linux-foundation.org
X-Gm-Message-State: AB4q+uHHcR/em/JTuNZY9xyZhfzbl7y3zqs31fimremb5FXaLIxMARJX
	Ryw++IQ+LTZ4bXYHfVThXOdpuLrAFDWSW19Mnwe5S47E4MCOLRve151BhSFlqpHCE25VOKlah9U
	0+M//nszBOHdKDZhr2uTdhgQO9nRUzFunOcslnDxpv5GAtNP6lzBxaWgNsaoXzEGlXabG24Qo23
	EsboHw+g4=
X-Gm-Gg: AZFdTZelhtGojB+PDBclFsiOj5DOSx3TfVK5gEXw5nq/2S9leZMj5gtsl0xHIhEXMSW
	e7J1q8o108LG6WT//64y3HjXvmkfsuRu6OvEDalaXFHOH8LJjJxq+bG0+eyudHtUviWgTirkqRS
	wm9IZryD9LED9bbC+CViMzrvaUXLt1eOEGfuWrjZOPd+Gkb4Kzp3ZLJzCMkcvlcBUHdU4HzAzh1
	Ew2Dfq5FA0BgFMJdL42KJMjONO3hmzwnscqRHtpmaUX7D2+kAZVUWkCdemV490FpLge0+QFuxg1
	j9TdbEa+lId4c0WlRhGTdBSDavTGgtdsik+6Bq6WAACzVaWleux9qXpqTcgzQln6B37n093B+27
	uuKupFZ9VDnZkvCqW0J77mzTXM8zN/x/0+vL4M6FOKyuIXJ9mHEo4
X-Received: by 2002:a5d:5f48:0:b0:4f1:4be1:887d with SMTP id ffacd0b85a97d-4f14be18a46mr33304700f8f.57.1798667503418;
        Wed, 30 Dec 2026 13:51:43 -0800 (PST)
X-Received: by 2002:a5d:5f48:0:b0:4f1:4be1:887d with SMTP id ffacd0b85a97d-4f14be18a46mr33304681f8f.57.1798667502902;
        Wed, 30 Dec 2026 13:51:42 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:1401:eb00:f6ac:f9d1:6f57:bfe])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efbba2373fsm66941988f8f.27.2026.12.30.13.51.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 13:51:41 -0800 (PST)
Date: Wed, 30 Dec 2026 16:51:38 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: kvm@vger.kernel.org, virtualization@lists.linux-foundation.org,
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
	bobbyeshleman@meta.com, cuitao@kylinos.cn, flyingpenghao@gmail.com,
	flyingpeng@tencent.com, mst@redhat.com, oss.patchbox@gmail.com,
	physicalmtea@gmail.com, pulpannie@gmail.com, stable@vger.kernel.org,
	stjepan.poljak@gmail.com, yangguikun19@qq.com,
	yhlee@isslab.korea.ac.kr
Subject: [GIT PULL v2] vhost,virtio: fixes, memcg accounting
Message-ID: <20261230165138-mutt-send-email-mst@kernel.org>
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
X-Mimecast-MFC-PROC-ID: _qolgYmm7639z8yaj9FQ9mYVu2qEDDvMmUVvwnpdmVg_1798667504
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Fixed up the missing chunks in 
      vhost: account the per-device kernel allocations to memcg
as pointed out by Linus.

Otherwise the same as v1.


The following changes since commit 87b69755cfd30f028f8f8822a7f1ea88036f7d88:

  Linux 7.4 (2026-12-20 12:38:16 -0800)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/mst/vhost.git tags/for_linus

for you to fetch changes up to 17761b73b318d3d4b512ec6bc22dd7199bdfe1f2:

  virtio_blk: validate zone append sector from device (2026-12-30 16:33:21 -0500)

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
 drivers/vhost/net.c           | 49 ++++++++++++++++++++++----------
 drivers/vhost/scsi.c          | 32 ++++++++++-----------
 drivers/vhost/vdpa.c          | 14 ++++++----
 drivers/vhost/vhost.c         | 17 +++++++----
 drivers/vhost/vsock.c         |  5 ++--
 drivers/virtio/virtio.c       |  5 ++--
 9 files changed, 173 insertions(+), 77 deletions(-)

