Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798713821;
	b=nmnxYS1vtvOYpUZlltYGqcSTFoC1QpqRbCUmNfgXHMxv4q+F/rK+hplJYB0htSPMeTpa
	 wpvIUGbytvDGGD6E4IpmuJ76D0ZhOAjdyFlIBK1XiGAYq9FTels9XsJkft0u13rASfvlL
	 bxuEipsISt9GNq/P1s/jZ4CO6ZVGskT/bBdY/spXHBE1fZjJqQUJWYZx7EvE+sj0e1KX5
	 kH3Xu203xEvEKM5wSA7kZBDQ34bl7y6Vo5430EScgJR/lz6Co1belrpIq7PluRDVhXgGH
	 yDmsiOBuZs/WwnJuoxHn7ydxKRBWSsW+vh3wc/s1McPrnDbCOQU76sSRpet6BTzRM1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798713821;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:Cc:Subject:
	 Content-Language:From:Content-Type:Content-Transfer-Encoding;
	bh=2BdMNIz4mMH5td6diBzh+1NoM9EtHC7a0O/rdM5qwG8=;
	b=NPREVBWc7pVmsZOwn9vtKvc65dBlQMV+ytytPNgPvmhw5nWT/wly91StPZSVHli6FJhs
	 QotfMp6NzSYYD9LmJna8DsSHGFNZtaQPuJ8l8olSJxup78CbvJ33DaK/pjm024j0cpwcY
	 kXKdMHeZkc3sUjC/AUMnsUjc3smrn8A9A8WElQY5RWadKihwZAG9Fvwffztt1eB8DNc10
	 1zHcuC5nGllORwgBLh4MGZ7cJSoMRncM7jrmZ47/WBLoyod8j81KBonJJlDH5eg9TZIMK
	 rqROOevmo9RllwjU7rOsWFivXab2y9iqvTsflQS+lw2bkkjB0j531PP+w0CmrRxWHmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gAjBPNHA;
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DB7A606A68D
	for <virtualization@lists.linux.dev>; Thu, 31 Dec 2026 10:43:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DB7A606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gAjBPNHA
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f8b7bb5e21so80485ad.0
        for <virtualization@lists.linux.dev>; Thu, 31 Dec 2026 02:43:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798713820; x=1799318620; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:from:content-language
         :subject:cc:to:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=2BdMNIz4mMH5td6diBzh+1NoM9EtHC7a0O/rdM5qwG8=;
        b=gAjBPNHAb/XnHeIkHLAn3Duvi8TIpkMf+LOoQC1NYmsMi9a88W0fq8UM6byrr7ImGu
         jGIiOFDBEkTTuQfDkYiE3dRNtqTaNFcCDPp95mHdt4w/PMMcjkXGEiS4zLJ6uHAt8of6
         gJDqTW1Ntb6a5hhBHbIb4Q2YNom7egDRi9V1KR/GjGvh6bEgr8RN47AI2W6sQkrvrgba
         ICVkGh9p+TFcbh//p9kPMOpZs8KFVxZ81aO+SYscOlvcAp36GX2/A4SWUkOZyl7XkkAI
         pwetENzsjfrp2ovhd3Q/Ne2FuVsatqXo95k0AoIg8+8qX/hVx9bvh/g2sT3e84NlBiIn
         lzDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798713820; x=1799318620;
        h=content-transfer-encoding:content-type:from:content-language
         :subject:cc:to:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2BdMNIz4mMH5td6diBzh+1NoM9EtHC7a0O/rdM5qwG8=;
        b=YvHi8+IUJAJv2uyGAE9Rh1xJGWpWk1ju1PkQIbHitfnX+1vnJRbhLR+NmPlJwaQfRd
         MEwUHd0yScZfBxgGmkfJAGZDC64YTnUo7LgC+f7lSXNEhLWS1HF9ujA7ozIfxPnf8og8
         i/wAdsASZh/W0ALHrTp0AdUeEWSd4yKvXLWrceKUShAS/13NxVK5VzdCDDyRbsr+Vsmj
         0yHFck4eunbWdQ5KLGUfp2tWrIhA7MVxBAA89RQzqCUJgXiDqCnc6vcGT2LHD9plpk0T
         u8NM/1SCdatNN4tWjiU3mQlKFMSOsDAQ8sWB819A2sBMykk2VQgLiBUjjjrE94JcRz/b
         DCzA==
X-Forwarded-Encrypted: i=1; AL+hErEPoo5aLJgxgbOKc2sWtT9s1FDDHKtQG7Uqdp0IMTB5Cb6y6Ao4oKkzyfHOa4Jh3ALER4kxZFFgi3pchJ9mDw==@lists.linux.dev
X-Gm-Message-State: AB4q+uFJgkU5jM2NHYhGeodk0RMQfbtQoLlgkPN1TL2c48EvOvdjKzt5
	IAkYzm0eHCdxJiCalJE6zRNN3P8+LJYurX82QoUzzBG+STSvl9HQwUvX
X-Gm-Gg: AZFdTZfHQZsMibbuGNPzfEez1iHoAFKAIT0VA6RV1Zgq8QQhrfppPSVTfg1vn2LFkFf
	E4XtN5KzDKS6S4R2+hfcfPZrJSb4XfQufyo4r+mX8Lo+5HEb+l/XyOowq0q1URrVrai8KYbUR8K
	++QJm3hGsBe+F+tOEtOMPZIY9nglvN3c46njkO3xo2Xo3kGIFzjd09b5HSV2pviD+oKqAEqCEtp
	QP9UCKtb3Wf8G26Tt9SLCA99RUHwCh4cJvuUn+N2fP/0w8Yn7b9+KPaXLZqlMewBdtkXaEdwlBb
	/UWU4ZRio9vstgZ+bNtzzVFCeGOLaZ+3JiVhoSlRcM5+nBtxYLoovvLdQ2mnrHuHszzpMfYt7xN
	aEHJlvQGgSwoNUBt78Vhe7nnF9nHClg31dW38wvIrRvjTuYoqKFZT/5piCX+Xb5NHWVdPhF0vXq
	RhdhmiFVkBTRv7all2SEvUaKO6pZC7Es5+g6xSrwzsaaQIMikO93yXnv82DrsVtPHV5HiA8nec+
	fuQ/qxwlXmn3BFlA4ktBKJ7RQeq0DUlMeLk5PsIrVQpo5noAfvLcpkMq0EBr0re6FspQdnrWFnX
	g/p6cCRHdq4Eb7sI4jexqoX3PMUqWxXq09+rhZI7/AAH+OH2QqBIHocI6A12+Fa9BLW98VQkoWB
	nXq32K8Bip9NgBBqmK2R1hh3mKAxCCUhRJov00t3kI9k=
X-Received: by 2002:a17:902:db0a:b0:2f7:202b:1da9 with SMTP id d9443c01a7336-2f7722cff4dmr394937685ad.2.1798713820338;
        Thu, 31 Dec 2026 02:43:40 -0800 (PST)
Received: from [192.168.29.105] ([49.43.117.78])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a212449sm248324675ad.25.2026.12.31.02.43.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 31 Dec 2026 02:43:39 -0800 (PST)
Message-ID: <1090bb48-924d-4582-b090-1d705f69e931@gmail.com>
Date: Thu, 31 Dec 2026 16:13:33 +0530
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: sgarzare@osdev.it, edumazet@kernel.org
Cc: stefanha@redhat.com, bobbyeshleman@meta.com, mst@redhat.com,
 pabeni@redhat.com, kuba@kernel.org, netdev@vger.kernel.org,
 virtualization@lists.linux.dev, kvm@vger.kernel.org,
 regressions@lists.linux.dev, stable@vger.kernel.org
Subject: [REGRESSION] vsock/virtio: SEQPACKET connection closed after 456
 small messages
Content-Language: en-US
From: Rahul Kumar Rai <learn.rahul.rai@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi,

On 6.18.71 and 7.4, all 456 send() calls succeed, but the first
recv() fails with ENOBUFS. With 455 messages, all 455 arrive.

This is AF_VSOCK/SOCK_SEQPACKET over vsock_loopback with default
buffer sizes. Each message is 100 bytes. The receiver waits one
second before reading.

Ubuntu mainline kernels under QEMU, 456 messages of 100 bytes each:

  kernel     sent    received
  7.0-rc4     456         456
  7.4         456           0  (ENOBUFS)
  6.18.71     456           0  (ENOBUFS)

In a separate run with 2,000 messages of the same size, 6.18.0
received all 2,000 and 6.18.71 received none. I haven't bisected it.

The sender has used only 45,600 of 262,144 bytes of credit, but the
receiver also limits the number of packets to
buf_alloc / SKB_TRUESIZE(0), which is 455 here. From reading the code,
059b7dbd20a6 ("vsock/virtio: fix potential unbounded skb queue") added
that check and a4f0b001782b ("vsock/virtio: reset connection on
receiving queue overflow") resets the connection when it is hit.

2a12c05aef21 ("vsock/virtio: collapse receive queue under memory
pressure") doesn't help here, because it leaves packets marked
VIRTIO_VSOCK_SEQ_EOM alone. That is every packet in this test.

Do you see it the same way?

I can share the test script. AI assistants helped with the analysis,
test and write-up.

Thanks,
Rahul
