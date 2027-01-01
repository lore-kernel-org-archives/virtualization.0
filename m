Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798832804;
	b=5qGlNlQ+X/1mot+U8E8jh81UFVLV6kQqNKgI6FYYwICWQcChbP5tcgC/pZLqxzGklxuh
	 +7LI9c7ECb7FB0ORzbo7tnM/bnzGwMaBOH2NKvpzne/5sRnl6VHZ3o4kfXJ+h8pCexGns
	 WR6/bOMvSIp4pfGI9UVcb7bZ7Dv8FsRnPhCEASpj/Jmvz3Ppein/5t+KGWRHaadCWDtTn
	 W0TpymqoBsGQnEIKt+gtauTCp3yXwtQ3160SPiAlhkJ2vJCP/pS9VXU1BhhqUToTYv668
	 /0o+cvxulBRbkxU7EiWDoqEX1hhb2WM8Whb7MiN6sAsUr7uMP7HW6u0QeIIeXgJs+fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798832804;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jy5y1orXpVgPrdNRGe7KGNjnteMP2ViHfEQ4ZLoxr30=;
	b=4x35e5Dy1lGUPWSmXCrPmr3oh8DZAXPzvHmplGUVha+EiAYfHRLi8vdfqOFNydtLRbmP
	 MYowXglgZEtVW++Xx7dwITq01w3s4WvQahUf4eJDXNGasLqdCm6I2DITS2173mM5h4aCX
	 DRjZ0GMKwIHDWJMEQfGmJPSFVQZqujbuCxj2r6DDuqZ5OwG2qFRPE9TVivUrnjZv78r0G
	 uPDj/eJHhbyJx7gIYRpuho27xHyiLnfRmkkZE6U2DlZhFOxXXGCe4BFRzlv7U2FsLpCvZ
	 ewAbMZMLrIV/ARaEz2xFOGPtNrvzF7U5cRWzkXW07xS2PfS1YjtFqZ1p9nnhPmC0XwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iVipXLMy;
	arc=none smtp.remote-ip=209.85.167.49
Received: from mail-lf1-f49.google.com (mail-lf1-f49.google.com [209.85.167.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2F15606A686
	for <virtualization@lists.linux.dev>; Fri,  1 Jan 2027 19:46:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2F15606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iVipXLMy
Received: by mail-lf1-f49.google.com with SMTP id 2adb3069b0e04-5c5a49171e3so6377757e87.3
        for <virtualization@lists.linux.dev>; Fri, 01 Jan 2027 11:46:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798832802; x=1799437602; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=jy5y1orXpVgPrdNRGe7KGNjnteMP2ViHfEQ4ZLoxr30=;
        b=iVipXLMy2oEMCsydEhXJNWlDGRDCmLOrXCvMJM9Fv+0Z45N+o8t53Zx4dDDszNhoxJ
         NKqmrdk+Z6a9962y8a71CWhK8hDnNEbbX1NI4BKP29EEdezWbsXl/gtyZIQE9bHZM+mh
         pGEkCbqsJWlvut5yIm8hlQYfg8sZCNt+wcWPHZknGi60hhC/Uo3Szcy/SsqPwsbFtFfY
         SKLQ0SYt7vDa5kflPtKPLEwYxU1f2D+MTrgY+OEkk3kde9WXkmDZg0g1V7uBXb+M+7bw
         Ps63/qUOT2Be7duxdMTFnwunoncu/ko4YIgOtfkB1iaoMnMhguS+7+YIZOdBkCYQZPjC
         E+vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798832802; x=1799437602;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jy5y1orXpVgPrdNRGe7KGNjnteMP2ViHfEQ4ZLoxr30=;
        b=nIx6lmxJqsTPzABpr7gszq9PKRci6iWFw9AEIY5IpgsEdtQR5Ez+iQVp+nPpNp2Qq7
         dBiuSN3Z1YFrBVr3TvfWST1MUpuEOSaEnA3M6nsJF9LN4pceZvGW4hEVmkuovGQ1GecT
         ns7QxijhyqmY8NAgT0CaAGV+/LCiyAoT5kAMuTs1guNcjrdaseYelLnH0Q92bpwThwWM
         5jrn8PPFhp35Y/8PC/o53SEJDPgr6pMqlGqp21cGAJPjD+6wr+dM7vzZ+c7hUXvCQIuC
         LklZ3NGNiXzfK5ZjnmKoUQyJOEAGOzp5sL/PzN/xJTuAbD6oEHVyrOroEPaD0Cat8E67
         1mBQ==
X-Forwarded-Encrypted: i=1; AL+hErHmHeWiN6UdLXSHNDjn2iJU+xeurCmomHN4dmIhVwQzvgZVu/qT31eR7eML89ITjs6t3wXYFutfqvcJKZLFBg==@lists.linux.dev
X-Gm-Message-State: AB4q+uEdw7Ad4xBY2sbP/fEkutADH0raCm09aurv3tcLtj1I5FXO1egN
	mYV0dQa9rKVjd7e95Mc8JxVNWLo2gBY8YG/rRuHQcasQpLApMQ/Um/pL
X-Gm-Gg: AZFdTZdYZkVHxeNSkzmSFMkAt/qOVdnveJPcVRl6rkYdQ3qxGq9VergUxbxwuSuSC/u
	H4PMYwv5QGQ9neSO0a3+hVzsXp7qPv6v8ScaEmFs34WHDWf6zzEux4v2ddRzh3y4k7f+BnFTdpK
	VZF144WH7VmBuuLLYO8RGzqlcwx+jmPimXXgaaCxlx4AXkhrceSGCkmOq8BibHcccnCilpywbMA
	h+VCW3YrIK/OavwcMgskz3thrCbaqJUb38yuJZqS+BGrkR+0JXxhcjUpjzHIjH/yCW2gjck/A1r
	hVE0ETg8UTrz6RNfsNXlEHNLJbOfLtfkNFJT+cxh0AoUoVO7an1qiTdm/oCq6EY6M8HSB5GYq9G
	bFfH+aV0tzjRhk5+Tbt2ZsIa14HoxYQ9zwkOgZ5xqPbnbgz4qhSlm//hBfCdwJ++87Bciy7QLsf
	dyAKkjqHru2f+baoPIykubTMaAz8W9reZ6/c5GB9R/nW5GBh8dnjb2rXvheh9e0OH1a0VIb734y
	1p9A1N2mPSMHU9Gf04mLGm48PdhZC4vLpJwoM5BRhQJLfwG+L8Bv4IeGAH+QW0MWNIHcFXQdDhq
	R+Hx+qKlGL1dpbafJTVW3id+XtKH+A7w3hrqMI6v/Eaz0xHiK0Qw4lr2Ou6KSh0IerS7hcHfujD
	n+SOfUyFpK4hNvUKVan1UJuLXlASw4ZhVPca3i4hkIj+TqGhtazHB61wlRooWRdI00zs=
X-Received: by 2002:a05:6512:110f:b0:5c5:51ef:285b with SMTP id 2adb3069b0e04-5c5a3ae519cmr7253480e87.4.1798832801597;
        Fri, 01 Jan 2027 11:46:41 -0800 (PST)
Received: from laptop.tail250202.ts.net ([2a03:ec00:b98a:f004:775e:56ca:ded0:5997])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c7785fcf61sm634446e87.56.2027.01.01.11.46.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 11:46:39 -0800 (PST)
From: Janis Edvarts Lacis <janislacis06@gmail.com>
To: netdev@vger.kernel.org
Cc: willemdebruijn.kernel@gmail.com,
	jasowangio@gmail.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	mst@redhat.com,
	eperezma@redhat.com,
	horms@kernel.org,
	magnus.karlsson@intel.com,
	maciej.fijalkowski@intel.com,
	sdf@fomichev.me,
	bjorn@kernel.org,
	ast@kernel.org,
	daniel@iogearbox.net,
	hawk@kernel.org,
	john.fastabend@gmail.com,
	kvm@vger.kernel.org,
	virtualization@lists.linux.dev,
	bpf@vger.kernel.org
Subject: [RFC PATCH net-next 0/8] tun: add AF_XDP TX zerocopy support for tap
Date: Fri,  1 Jan 2027 21:45:30 +0200
Message-ID: <20270101194538.934666-1-janislacis06@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

This series implements AF_XDP zerocopy support for the tap driver. Some
inspiration was taken from an old patch (and comments on it) by
Yunjian Wang <wangyunjian@huawei.com>.
Link to the patch:
    https://lore.kernel.org/netdev/1709118356-133960-1-git-send-email-wangyunjian@huawei.com/

Performance testing was done on an AMD Ryzen 5 5600X host running
Linux 7.4.0-rc7+ and QEMU 8.2.2. The guest ran Linux 6.8.0-155-generic
with two vCPUs and a single virtio_net queue pair.

The host ran xdpsock with the following flags:

    `xdpsock --txonly -i <IFACE> -s {64|512|1024} -b <BATCH_SIZE>
                -N {-z|-c} -d 13`

The guest ran `xdp-bench <IFACE> drop` to measure pure
throughput.

For single-packet batches, zerocopy improves throughput by up to 278%.
For batch sizes of 32 and above, the improvement ranges from 28% to 44%.

Zerocopy throughput remains relatively insensitive to batch size
across all tested packet sizes.

Full benchmark result table in Mpps:
+-------+------+------+-------+------+------+-------+------+------+-------+
|       |         64 B        |        512 B        |        1024 B       |
+-------+------+------+-------+------+------+-------+------+------+-------+
| batch | copy |  zc  | delta | copy |  zc  | delta | copy |  zc  | delta |
+-------+------+------+-------+------+------+-------+------+------+-------+
|     1 | 0.82 | 3.02 | +266% | 0.79 | 2.97 | +278% | 0.76 | 2.86 | +277% |
|     8 | 2.03 | 3.00 |  +48% | 1.88 | 2.96 |  +57% | 1.70 | 2.85 |  +67% |
|    16 | 2.09 | 2.97 |  +42% | 2.06 | 2.96 |  +44% | 1.93 | 2.85 |  +48% |
|    32 | 2.20 | 2.96 |  +35% | 2.13 | 2.95 |  +39% | 2.00 | 2.86 |  +43% |
|    64 | 2.22 | 2.88 |  +30% | 2.12 | 2.96 |  +39% | 2.00 | 2.85 |  +43% |
|   128 | 2.17 | 2.77 |  +28% | 2.13 | 2.96 |  +39% | 1.99 | 2.86 |  +44% |
|   256 | 2.16 | 2.95 |  +36% | 2.13 | 2.97 |  +39% | 2.00 | 2.86 |  +43% |
+-------+------+------+-------+------+------+-------+------+------+-------+

Janis Edvarts Lacis (8):
  xsk: remove DMA requirement on xsk_pool
  net: add NETDEV_XSK_POOL_DISABLE notification
  tun: prepare for xdp descriptors in the ring
  tun: add XSK descriptor consumption and completion
  tun: add XSK pool management
  tun: retry XSK TX when ring space becomes available
  vhost_net: drop xdp descriptors on pool disable
  tun: advertise XSK zerocopy

 drivers/net/tun.c         | 434 +++++++++++++++++++++++++++++++++++++-
 drivers/vhost/net.c       |  81 ++++++-
 include/linux/if_tun.h    |  50 ++++-
 include/linux/netdevice.h |   1 +
 net/core/dev.c            |   2 +-
 net/core/lock_debug.c     |   1 +
 net/xdp/xsk_buff_pool.c   |   7 -
 7 files changed, 559 insertions(+), 17 deletions(-)

-- 
2.43.0

