Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.226.149.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797350380;
	b=33CklR9FpVyE5owRou3qS03wXVIUqCEzR/4mis3+fYXgzpPycN06ltRZscDjeTEPCpyl
	 mrsQHpCclG3A5R+LPJXRHbQltP0CTRzHp1Uh/6w/GerGJipk9Ov5TQ7bYtirjm9UD+HGP
	 Fy+WFipsu5KyztVzCatMMvcemwUcng6LOdBst5wsGnkRGrMBgb1vDMO3S/S0I7cvqYZ/L
	 N5bbWvE+bkS6gZNz0Y2hjSp5zw9LEhsgUST+2gazy+ZkZ3WDR7KDJwXJzdHgF+ibjX7bt
	 YpFuBmSLfCGoJjfhHTO5+p5iLG46mbgtnoISUK5YLFdMSN8NSMhfg2GUksuqIimzWaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797350380;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:From:Subject:
	 Date:Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=0xXJzqpZS2sRzmMiKD9r/PJtaO++MsDMqPEoJZx3KIg=;
	b=1yhzAy47oUD747nhIVRFRAFZtb0GAhweZtNH0CAJAqkkN906gi1I3mJxptgbEvmfNzeO
	 iXWHhJ0uGkZ7S+RfwplOl3ba29DLzLJZfVe61jJ3g+QleAfaH/QcLxpNVvZTisM7G0Sgv
	 AMtKOK3a7R/jRVXc3n1NYzelQtlKG0l16XRyinJFtY4BmtkQMqFU3VhVY6h4iPqf9lVyb
	 ew4zAvTDrm+rtEN782MJScJ9qGbYmX8LOpbJoOyx9Gz9pJtwKczr1QkvpfyCRac0xTMCp
	 /1uQ3IVwAzZg09NDwcyK2TxlnxauApUjx39emruBZQQa/Ajh4UI0BvHuQ7i5YdKQOpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rbox.co;
	spf=pass smtp.mailfrom=rbox.co;
	dkim=pass header.d=rbox.co header.i=@rbox.co header.a=rsa-sha256 header.s=selector1 header.b=tx7D2Exv;
	arc=none smtp.remote-ip=185.226.149.37
Received: from mailtransmit04.runbox.com (mailtransmit04.runbox.com [185.226.149.37])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC79E606A336
	for <virtualization@lists.linux.dev>; Tue, 15 Dec 2026 15:59:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC79E606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rbox.co
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rbox.co
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rbox.co header.i=@rbox.co header.a=rsa-sha256 header.s=selector1 header.b=tx7D2Exv
Received: from mailtransmit03.runbox ([10.9.9.163] helo=aibo.runbox.com)
	by mailtransmit04.runbox.com with esmtps  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256
	(Exim 4.93)
	(envelope-from <mhal@rbox.co>)
	id 1xdUwB-0038Uk-AI; Tue, 15 Dec 2026 16:59:35 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=rbox.co;
	s=selector1; h=Cc:To:Content-Transfer-Encoding:Content-Type:MIME-Version:
	Message-Id:Date:Subject:From; bh=0xXJzqpZS2sRzmMiKD9r/PJtaO++MsDMqPEoJZx3KIg=
	; b=tx7D2Exvrfhn5YgHhQXey6LPe+OlhL8RngpWqfOereDbwwxoOZdKymhBN2d1nxwimzsodIjQ1
	JamIPij1UKuZHWxDhT+8q2ZZOB/nl4xeCfp1HAgZHYyarW70Vhk2J89H7p7EKruXFdmqbUPahkbaQ
	fQHrUD6uK/5wya95dkUUTYrunR4sWFc21J3Y1mSD0DMtBhtXhtNpjMRdeolNkP/GJ06RTEkOPtVRO
	v1VmWO0Wqohdy4YCZBFXgyxIorw+mLo5QM12E+0CTMrtu9zfGsoeRrIO5bwoYBLJyGPayRLYsSBsC
	d3Ua17yhLzZp/5dzFuBEwLE6dUvbQQBhfZWQKA==;
Received: from [10.9.9.72] (helo=submission01.runbox)
	by mailtransmit03.runbox with esmtp (Exim 4.86_2)
	(envelope-from <mhal@rbox.co>)
	id 1xdUvv-0007px-O4; Tue, 15 Dec 2026 16:59:19 +0100
Received: by submission01.runbox with esmtpsa  [Authenticated ID (604044)]  (TLS1.2:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
	(Exim 4.95)
	id 1xdUvh-0050Zv-V6;
	Tue, 15 Dec 2026 16:59:06 +0100
From: Michal Luczaj <mhal@rbox.co>
Subject: [PATCH net 0/4] vsock: fix loopback ns local-mode SEQPACKET
 permission
Date: Tue, 15 Dec 2026 16:58:47 +0100
Message-Id: <20261215-vsock-ns-loopback-seqpack-v1-0-c9a98e4aeb34@rbox.co>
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
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWM2wrCMBBEf6XMs4EmQi/+iviQxK1ulSRmaxFK/
 72pfZo5A3MWCGUmwaVakGlm4RgK6FMF/7ThQYrvhWFq02ijtZol+pcKot4xJmdLF/qkPW1Ltu/
 OXeNqj/JPmQb+/d1XBJpwO0b5upH8tFuxrhvI2+iEggAAAA==
X-Change-ID: 20261211-vsock-ns-loopback-seqpack-a7ea98386b0c
To: Stefano Garzarella <sgarzare@redhat.com>, 
 Bobby Eshleman <bobbyeshleman@meta.com>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
 "Michael S. Tsirkin" <mst@redhat.com>, Shuah Khan <shuah@kernel.org>
Cc: virtualization@lists.linux.dev, netdev@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, Michal Luczaj <mhal@rbox.co>
X-Mailer: b4 0.15.2

Local-mode same-ns loopback SEQPACKET should be allowed.

Extend vsock/vmtest.sh to check SEQPACKET connectivity as well.

Signed-off-by: Michal Luczaj <mhal@rbox.co>
---
Michal Luczaj (4):
      vsock: allow SEQPACKET for local-mode same-ns loopback
      selftests/vsock: parametrize __test_loopback_two_netns()
      selftests/vsock: simplify loopback tests
      selftests/vsock: extend loopback tests with SEQPACKET

 net/vmw_vsock/vsock_loopback.c          |  2 +-
 tools/testing/selftests/vsock/vmtest.sh | 62 +++++++++++++++------------------
 2 files changed, 30 insertions(+), 34 deletions(-)
---
base-commit: 4b03a84818d3faaee5bea2a76a1a07cac3922bde
change-id: 20261211-vsock-ns-loopback-seqpack-a7ea98386b0c

Best regards,
--  
Michal Luczaj <mhal@rbox.co>

