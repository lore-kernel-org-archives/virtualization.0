Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.226.149.38
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797543336;
	b=nOWHTSIlUpsT76HJOE6B1yvUC4ZMOczefz2OuU5gt+ylPLUk9zs50AsR9wyKZfxpGKJX
	 GLNlSnNnuDKbsy3r7QDUWqD/UEqoyV4cen0bvzMfbjc0mX00MevgOcqHYjDVDBb3XB2W7
	 gcTv1YhdJk4hviBjPBdaxXPgTo8csc2zayNGuAqDQdwzrqACz53gGdZa9yXjLJULvd6/T
	 UF5WrHKYN4H5FyXIZSpdGv4aC8P4gv9dEBb9vMtaP7e7LnIH0GLkwa4GPgib8VG2Bxmj7
	 nMlAhDLsDW1QopOYvF3q5J2LJX66392AfEyOXrabzeZsn8BDdjqunb1E0WZSXesnp0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797543336;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:From:Subject:
	 Date:Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=mZ2B+SCPNndBPjr4HCzWxzQpriRtYN8udXZkdN/MHSg=;
	b=4oyICyVJE1JbvQ+Xam1jkbDahprlrH7k2IF5tAwqKWZ5UVC9WDArUFVwkynVZblC9a5N
	 w7snYcHnwqgpO99VMX5Fh+PzQGr6Ti4+72Fl5G2gHQ4K8mQXqzXJNGvWNr5Qq6OEyEhXG
	 kws91VD0WafKVrUX+bJOIgh1MpM2lKanuh8Saf1K8kj5izD4gf2i7Sh/sMR4AEk87Ny0A
	 Um5bp4/tafGyS/NFdO42ILU2pggvFh6eh3IxP2uBqKeNrNsYOFkKtigRYmuCo2+W84thc
	 jnjeX5Q0dHRcpXYunAbU+3u8kt70e8I0y6ahl+ex+BUxhR0qjS6S4QtrFIAlN4z+I5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rbox.co;
	spf=pass smtp.mailfrom=rbox.co;
	dkim=pass header.d=rbox.co header.i=@rbox.co header.a=rsa-sha256 header.s=selector1 header.b=OZuozTRL;
	arc=none smtp.remote-ip=185.226.149.38
Received: from mailtransmit05.runbox.com (mailtransmit05.runbox.com [185.226.149.38])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD7D3606A32D;
	Thu, 17 Dec 2026 21:35:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD7D3606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rbox.co
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rbox.co
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rbox.co header.i=@rbox.co header.a=rsa-sha256 header.s=selector1 header.b=OZuozTRL
Received: from mailtransmit02.runbox ([10.9.9.162] helo=aibo.runbox.com)
	by mailtransmit05.runbox.com with esmtps  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256
	(Exim 4.93)
	(envelope-from <mhal@rbox.co>)
	id 1xeJ8I-00AnEe-MH; Thu, 17 Dec 2026 22:35:26 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=rbox.co;
	s=selector1; h=Cc:To:Content-Transfer-Encoding:Content-Type:MIME-Version:
	Message-Id:Date:Subject:From; bh=mZ2B+SCPNndBPjr4HCzWxzQpriRtYN8udXZkdN/MHSg=
	; b=OZuozTRLBuWaxIuk123z4ZhikMpUoTxNT+MmfN51PZ9RGLmlHiqghxuGXFYcVHLFINyVj7oSW
	3HwT3zWRk1yWYXtNB76WLiQUHNru+qwnjl57BS0CBvktK+ksWm4/40/4kTxdgBkIst5lEQT5unme+
	V3GeBcWEm8Tm6LCrsXYrg2531vvCn25EmDRtbMiVsaTkyLwqHEYJ/MCUqhuUZd9YNibQ0gz8LXb4h
	pYJdZQzO2HZS6vBgBD5g8dHy2DO8+wy0QIUaknAkDqwCds2RRnCk3CRMU+gSlpsmKpPyySf79pAID
	PYr2vLSoew93XVAzjCnJpl1WLh8oaPd4mdV4Bg==;
Received: from [10.9.9.74] (helo=submission03.runbox)
	by mailtransmit02.runbox with esmtp (Exim 4.86_2)
	(envelope-from <mhal@rbox.co>)
	id 1xeJ8D-0001lo-CP; Thu, 17 Dec 2026 22:35:21 +0100
Received: by submission03.runbox with esmtpsa  [Authenticated ID (604044)]  (TLS1.2:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
	(Exim 4.95)
	id 1xeJ7w-00EENI-Aa;
	Thu, 17 Dec 2026 22:35:04 +0100
From: Michal Luczaj <mhal@rbox.co>
Subject: [PATCH net v2 0/5] vsock: fix loopback ns local-mode SEQPACKET
 permission
Date: Thu, 17 Dec 2026 22:33:44 +0100
Message-Id: <20261217-vsock-ns-loopback-seqpack-v2-0-27b740ab40e6@rbox.co>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/32OwRKCMAxEf4XJ2Tq0IIIn/8Ph0NYoVafBBjs4D
 P9uQc+ekt3Z7MsEjMEhwyGbIGB07MgnoTYZ2E77Kwp3ThpUriqppBSRyd6FZ/Eg6o1OO+OzX6b
 eo27qoq5MbiHd9wEvbly7T+BxgPZr8svc0A5L6xLrHA8U3usHUa7hH2z3BxalyIVtEhBLjaYoj
 8HQuLUE7TzPHxT/tCDXAAAA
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

Stefano, Bobby, I wasn't sure if you'd be okay with the v2 approach in
"selftests/vsock: parametrize __test_loopback_two_netns()", so I didn't
carry some of your R-b. Please take a look.

Issue found during review. See
https://lore.kernel.org/netdev/170b397a-0ccb-43d0-9405-a496f873309d@rbox.co/

Signed-off-by: Michal Luczaj <mhal@rbox.co>
---
Changes in v2:
- Make terminate_pids() wait for processes to exit (Sashiko)
- Handle MIPS unusual SOCK_STREAM value (Sashiko)
- Move `shift` after extracting args (Bobby)
- Link to v1: https://patch.msgid.link/20261215-vsock-ns-loopback-seqpack-v1-0-c9a98e4aeb34@rbox.co

---
Michal Luczaj (5):
      vsock: allow SEQPACKET for local-mode same-ns loopback
      selftests/vsock: make terminate_pids() synchronous
      selftests/vsock: parametrize __test_loopback_two_netns()
      selftests/vsock: simplify loopback tests
      selftests/vsock: extend loopback tests with SEQPACKET

 net/vmw_vsock/vsock_loopback.c          |  2 +-
 tools/testing/selftests/vsock/vmtest.sh | 69 +++++++++++++++++----------------
 2 files changed, 37 insertions(+), 34 deletions(-)
---
base-commit: 201d2a039c74e51989e8d6ddf900068efe274621
change-id: 20261211-vsock-ns-loopback-seqpack-a7ea98386b0c

Best regards,
--  
Michal Luczaj <mhal@rbox.co>

