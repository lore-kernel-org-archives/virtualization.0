Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.226.149.38
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797350376;
	b=tQr+lQYQNby523MvVXhNdvXs39PnVweQ4RZTQBaAzjtWb25PvqfIzOV2yzCl1MR9+tOx
	 pwQ8qad82QvMXTtY13fdpjZ5kjcEw0VMjf2FZevZ5ft3nJa3eKECDS4lrq7vAzZWSNmzj
	 7zBNgPh6BtcRewhib4C7sAYsmY8hvT43WAaGKIKu6TmZlFFo3lFqZWp46Iqma+9RYZDAq
	 xPVVpHt7nKj+731IlrrwedMh3dFocsFOu6wRXQ0xcIBkd/xb2fzf+lvMVE0k2jnCHqtBV
	 hJwHeM6Xiw/S2GBXgIzAE6XvhYSuv4n7KziFR9TNIHeSqsDtLmZNvFHZGX4mXBUr2NQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797350376;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=32ZIjXaOChWul7OYIMm/OCwwQe45pg1DnQiH7sp2hw4=;
	b=u0WyeLVzCjo2J4mnE8SLUsDTuFXOnp28PHJGrO8NKkJ6gZjEE6stXJVs82il/lY+sxI7
	 icXlXSaH19+1AYJd3rID6IBqeD0ifJG44YaO/kZhWYvg5yWHPEHV/UuEPqGyeqBRofJoU
	 YPFCYgglHZEmOX+eigBQgfySFuvV3w8AZc3sEaCN2ZXH8+QXfrFQCnH3kWhKEWNVEzfjQ
	 WoyTJDuDeof46d5i/dcgGoLLR1wXtv+UZKEhry5r/WPFW/yogpfZeO6NYhv/+bEJb8pWs
	 whWRgmi8VhxQFLQYG2GqDIif8WoLM96Al4sTXF61pUjL8nxprlxjM6FpxfmKdftOP6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rbox.co;
	spf=pass smtp.mailfrom=rbox.co;
	dkim=pass header.d=rbox.co header.i=@rbox.co header.a=rsa-sha256 header.s=selector1 header.b=ph4YjXOR;
	arc=none smtp.remote-ip=185.226.149.38
Received: from mailtransmit05.runbox.com (mailtransmit05.runbox.com [185.226.149.38])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83362606A334;
	Tue, 15 Dec 2026 15:59:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83362606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rbox.co
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rbox.co
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rbox.co header.i=@rbox.co header.a=rsa-sha256 header.s=selector1 header.b=ph4YjXOR
Received: from mailtransmit03.runbox ([10.9.9.163] helo=aibo.runbox.com)
	by mailtransmit05.runbox.com with esmtps  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256
	(Exim 4.93)
	(envelope-from <mhal@rbox.co>)
	id 1xdUw1-003JF9-J2; Tue, 15 Dec 2026 16:59:25 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=rbox.co;
	s=selector1; h=Cc:To:In-Reply-To:References:Message-Id:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From;
	bh=32ZIjXaOChWul7OYIMm/OCwwQe45pg1DnQiH7sp2hw4=; b=ph4YjXOR4twzZsxhe5Hx39Dgxv
	xdI86jHxPRGdF5O1/nPgEwoJ91JK5JoIMk/xvKF28etSeDrdz8lZeKqej+L6UnWFZsXDHQsg21fal
	kyB0NSTZmEftJCULC4eq0fMvZ/F5swyBCFifTByiMuqXh5pZ/RWkZ1gZ6z7W3aCaVfONdNYoPXaFa
	nEjZOWoki3G1ayQ5KzyiahrPQNWOc27f31bQ0SYKgIKk1oydtvZRDlTlIxwErHmlzBPRN2hJSpnsc
	KQhM7ngm04A4zRMWSM5/uPS6yhbN3FZS63oFMY4gftyad4+Ydb6XrTneE/fW0TF5rTcLWFzKXU2z0
	M1/d9a9w==;
Received: from [10.9.9.72] (helo=submission01.runbox)
	by mailtransmit03.runbox with esmtp (Exim 4.86_2)
	(envelope-from <mhal@rbox.co>)
	id 1xdUvv-0007pt-Gp; Tue, 15 Dec 2026 16:59:19 +0100
Received: by submission01.runbox with esmtpsa  [Authenticated ID (604044)]  (TLS1.2:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
	(Exim 4.95)
	id 1xdUvi-0050Zv-P2;
	Tue, 15 Dec 2026 16:59:06 +0100
From: Michal Luczaj <mhal@rbox.co>
Date: Tue, 15 Dec 2026 16:58:48 +0100
Subject: [PATCH net 1/4] vsock: allow SEQPACKET for local-mode same-ns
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
Message-Id: <20261215-vsock-ns-loopback-seqpack-v1-1-c9a98e4aeb34@rbox.co>
References: <20261215-vsock-ns-loopback-seqpack-v1-0-c9a98e4aeb34@rbox.co>
In-Reply-To: <20261215-vsock-ns-loopback-seqpack-v1-0-c9a98e4aeb34@rbox.co>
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

