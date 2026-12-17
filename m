Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.226.149.38
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797543336;
	b=ZNM1Y3UyljuD+vOPWILkqpRVcJF2t6qTsFS1j5jWYVMlCqH502dz4neqlzLduJyuNxHe
	 Ce2gXP1RAshbtcZSc1MZ1u2Kb5/+kCX2waOGhZX0xIf4mwAmmXkvmj/MZEf9FdgFMd2en
	 xp4Afd/SJOQa5hP7ntuwUbxE6sC29aljqhl6hnC/Kaj0fv/lsgDq4A8b1kChxM5/8tnzt
	 jPLBZaocSXrhlV+eGztDxqNXz54Cj+zg8xep6DdvHfT1bCLRQg/yBWgJsrYMnUcWyFQA1
	 mDEospaNw30Oj3wAjeqwI8O3s0iUwTuKSb3Mtr5legkS7OhcXO9sxVLm7868yTi02KA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797543336;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=KPWvIlI+vYWFXiFrvrUDv4ycCFUJmPXPpOE6wip7KrM=;
	b=SqZx48l2J96rUkotzum32Dq+uba22omN9FLK1OFQpbtPnwLdUxSoEUHSKdNvYMBdWuaE
	 tA9xS1uOuypS6B214AJIPmFWRolWMP7+Qus4SfsyK2y+IAq4dSb4Wfc6OyFr/eiCucyme
	 hj4AH10/GoXbAqlOW0354s3BxVxpFqJkI2yVmmOdRctMhFPQm/FNfLJk9IBSs1NNDWprb
	 W2eYL3uB2ZcvTInlY2MEtU4IOM0beSkGhGeAknj1HnUCgYqbYinEq5cUTghccZlcjTugV
	 2ERwHHh3AlI87cYzkBmVaDHfCs6WNaClz0M9bQrDJ5CuMrZ3JNTlKGAnJ8cPTF4+jyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rbox.co;
	spf=pass smtp.mailfrom=rbox.co;
	dkim=pass header.d=rbox.co header.i=@rbox.co header.a=rsa-sha256 header.s=selector1 header.b=HP3vkEWR;
	arc=none smtp.remote-ip=185.226.149.38
Received: from mailtransmit05.runbox.com (mailtransmit05.runbox.com [185.226.149.38])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94E5C606A323
	for <virtualization@lists.linux.dev>; Thu, 17 Dec 2026 21:35:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94E5C606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rbox.co
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rbox.co
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rbox.co header.i=@rbox.co header.a=rsa-sha256 header.s=selector1 header.b=HP3vkEWR
Received: from mailtransmit02.runbox ([10.9.9.162] helo=aibo.runbox.com)
	by mailtransmit05.runbox.com with esmtps  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256
	(Exim 4.93)
	(envelope-from <mhal@rbox.co>)
	id 1xeJ8H-00AnEL-LG; Thu, 17 Dec 2026 22:35:25 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=rbox.co;
	s=selector1; h=Cc:To:In-Reply-To:References:Message-Id:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From;
	bh=KPWvIlI+vYWFXiFrvrUDv4ycCFUJmPXPpOE6wip7KrM=; b=HP3vkEWRZwI83XS/Ux0i4Q6BwT
	YjV+WzKwbX8JeUoqEJOs6+EpomViRyB9V1NDMy0IH0w82WnhmCkxuxSANRohlDxQblEc5GVNnDlR9
	fSz39Xhk+iida41hloegXZZunBGI8fYJGfAKYWaSQ+0mGDdWVDpCvzrP7bfKQAOCuCidfzEy+FUP2
	v0PE0Sh0StnboPVHuLY+4Pu8DPDBFJlygN+NRYMbqdwi0V8N10L+r8fgScY5BJj8tMP5i6X8vbblg
	dObrxYCn+2v2W5vsDtPocttvj7pcSZgxxEef17pKJhXincx8BFOzN/CUlKdRI+UTaFXI3Kub8drS2
	B/eWQlfA==;
Received: from [10.9.9.74] (helo=submission03.runbox)
	by mailtransmit02.runbox with esmtp (Exim 4.86_2)
	(envelope-from <mhal@rbox.co>)
	id 1xeJ8C-0001l5-69; Thu, 17 Dec 2026 22:35:20 +0100
Received: by submission03.runbox with esmtpsa  [Authenticated ID (604044)]  (TLS1.2:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
	(Exim 4.95)
	id 1xeJ7x-00EENI-Ns;
	Thu, 17 Dec 2026 22:35:05 +0100
From: Michal Luczaj <mhal@rbox.co>
Date: Thu, 17 Dec 2026 22:33:46 +0100
Subject: [PATCH net v2 2/5] selftests/vsock: make terminate_pids()
 synchronous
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
Message-Id: <20261217-vsock-ns-loopback-seqpack-v2-2-27b740ab40e6@rbox.co>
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

Cleanup kill()s socat and returns immediately, without reaping it. Between
the signal and the actual exit, socat may still hold some shared resources
(e.g. port number), so the next iteration can fail. Fix that theoretical
flakiness: wait for the process to exit.

Signed-off-by: Michal Luczaj <mhal@rbox.co>
---
Note: one unusual user of terminate_pids() is `vm_ssh ...` cleanup in
check_ns_delete_doesnt_break_connection(). Should it be handled solely by
terminate_pidfiles()?
---
 tools/testing/selftests/vsock/vmtest.sh | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/tools/testing/selftests/vsock/vmtest.sh b/tools/testing/selftests/vsock/vmtest.sh
index e92a5a81539a..48440ca32e9e 100755
--- a/tools/testing/selftests/vsock/vmtest.sh
+++ b/tools/testing/selftests/vsock/vmtest.sh
@@ -461,6 +461,10 @@ terminate_pids() {
 	for pid in "$@"; do
 		kill -SIGTERM "${pid}" &>/dev/null || :
 	done
+
+	for pid in "$@"; do
+		wait "${pid}" &>/dev/null || :
+	done
 }
 
 vng_dry_run() {

-- 
2.56.1

