Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.226.149.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797543336;
	b=zZQfhCUlTzypdXJCuOxrCggxaCTxfQ+RZlpHservXYQ2wNfZMCLAzJ0xNj8tLu9APLCl
	 /wLPRaE99L8ZQ1uOBmYOlyK7rss9gIaxNgypq5fsx/zYXJYrFuSKAwxjIMPsW0+NfW9NB
	 T64I3lLw0QjkHdXK/jDNCBuOdYixCyKEV4sO5KpIogJ7mAXNCJO8mCsG6KXEvEexX66ni
	 Cp0D4h5actXj0ZygfRm6mi9dnd6/GhgdA5ecrXdTq8Rrht8kl15mshP7g+ALuxkQsX1Yi
	 hr2Tkm8jS4cFWAorq2tAP2/4UaU6apUuf6LWmnNjwlq3VnehW89BxYDhpNRwUcAHInQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797543336;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=JIrHimtephN0S75VftIKjhdGekwQRbf8hb1RfJOIoBw=;
	b=WMohMjERBM6mg/HpDlNONmWUoiZHoPWw3D4CyTA9tY7OGZaOIAnVHgA/U2MZRFEFHpPK
	 u8QOvqnb0s+k8hD0km2EVnLTCTjiGt4k2XztoFBUlWrSPZ2o47imuRr5o8bxWqETYGEoO
	 zJobisVoR3k5n8IppcV0vQQCLJlQHk/Ys6Yckjzxi0UL66T4ynwobZOJRE1fMuOtlYGJ4
	 8oD73NpQNep6XJwmFJCKfQg919EuYwmSbGeRhn0rQxPFcN+oiqpNLGh7pCisp7ICoi2KX
	 DusPldOYH3awf9l8mbD2wxLaqh+j7WM3YcT5fp4+/+PpVTORHzwD4XCQL4lHznwVt1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rbox.co;
	spf=pass smtp.mailfrom=rbox.co;
	dkim=pass header.d=rbox.co header.i=@rbox.co header.a=rsa-sha256 header.s=selector1 header.b="m/igfmmj";
	arc=none smtp.remote-ip=185.226.149.37
Received: from mailtransmit04.runbox.com (mailtransmit04.runbox.com [185.226.149.37])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 924C5606A31D;
	Thu, 17 Dec 2026 21:35:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 924C5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rbox.co
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rbox.co
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rbox.co header.i=@rbox.co header.a=rsa-sha256 header.s=selector1 header.b=m/igfmmj
Received: from mailtransmit02.runbox ([10.9.9.162] helo=aibo.runbox.com)
	by mailtransmit04.runbox.com with esmtps  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256
	(Exim 4.93)
	(envelope-from <mhal@rbox.co>)
	id 1xeJ8H-00AbEu-Fg; Thu, 17 Dec 2026 22:35:25 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=rbox.co;
	s=selector1; h=Cc:To:In-Reply-To:References:Message-Id:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From;
	bh=JIrHimtephN0S75VftIKjhdGekwQRbf8hb1RfJOIoBw=; b=m/igfmmjRDI7P5bvM1hFH5cSlG
	pU+76k2cNIERFrY53YZK4W/2uxOijy1sTg5Jwp6LjKoaI3HjXWi7aFD26CkaK8qY5lswxrMVmb+FN
	0f+ZjXlQ4053dy6MphUrr4qiDNxNZb13tp6bFaSi+KBMKrDdgnr0DQvIdq0KT28yizf7GcxyiiKcF
	AlQM8dFueGeVGexC6rLXoXfZoEIRY1xf6MQXIYhvJbKvmpI910qeRPCdQWgk7Zqkir2g9DyZz38Ef
	hoBWGv2GWsglVTyHO0a9BOdPhydSMN1H6wrFmnbAL/V24pzkXS9DutnZRsoND8MnqdRhE8b4qoX5G
	vi4YqGaQ==;
Received: from [10.9.9.74] (helo=submission03.runbox)
	by mailtransmit02.runbox with esmtp (Exim 4.86_2)
	(envelope-from <mhal@rbox.co>)
	id 1xeJ8B-0001kt-W3; Thu, 17 Dec 2026 22:35:20 +0100
Received: by submission03.runbox with esmtpsa  [Authenticated ID (604044)]  (TLS1.2:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
	(Exim 4.95)
	id 1xeJ7x-00EENI-1p;
	Thu, 17 Dec 2026 22:35:05 +0100
From: Michal Luczaj <mhal@rbox.co>
Date: Thu, 17 Dec 2026 22:33:45 +0100
Subject: [PATCH net v2 1/5] vsock: allow SEQPACKET for local-mode same-ns
 loopback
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
Message-Id: <20261217-vsock-ns-loopback-seqpack-v2-1-27b740ab40e6@rbox.co>
References: <20261217-vsock-ns-loopback-seqpack-v2-0-27b740ab40e6@rbox.co>
In-Reply-To: <20261217-vsock-ns-loopback-seqpack-v2-0-27b740ab40e6@rbox.co>
To: Stefano Garzarella <sgarzare@redhat.com>, 
 Bobby Eshleman <bobbyeshleman@meta.com>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
 "Michael S. Tsirkin" <mst@redhat.com>, Shuah Khan <shuah@kernel.org>
Cc: virtualization@lists.linux.dev, netdev@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, Michal Luczaj <mhal@rbox.co>
X-Mailer: b4 0.15.2

Since virtio transports ns support was added, SEQPACKET socks (unlike
STREAM ones) have only been allowed in global mode; local-mode same-ns case
was broken. Flip the enable switch for SEQPACKET. The actual ns-to-ns
validity is checked in vsock_net_check_mode().

Fixes: a69686327e42 ("vsock: add netns support to virtio transports")
Suggested-by: Bobby Eshleman <bobbyeshleman@meta.com>
Reviewed-by: Stefano Garzarella <sgarzare@redhat.com>
Reviewed-by: Bobby Eshleman <bobbyeshleman@meta.com>
Signed-off-by: Michal Luczaj <mhal@rbox.co>
---
 net/vmw_vsock/vsock_loopback.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/vmw_vsock/vsock_loopback.c b/net/vmw_vsock/vsock_loopback.c
index 8068d1b6e851..f66dcfd6a313 100644
--- a/net/vmw_vsock/vsock_loopback.c
+++ b/net/vmw_vsock/vsock_loopback.c
@@ -117,7 +117,7 @@ static struct virtio_transport loopback_transport = {
 static bool
 vsock_loopback_seqpacket_allow(struct vsock_sock *vsk, u32 remote_cid)
 {
-	return vsock_net_mode_global(vsk);
+	return true;
 }
 
 static void vsock_loopback_work(struct work_struct *work)

-- 
2.56.1

