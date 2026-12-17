Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.226.149.38
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797543336;
	b=enA3nfe1PTNvCz+rAmlxijgcoRaxUyx2WrBFVgEU1UIIUSvbTWyTyA53CMj9bml2SvJC
	 KTC3TYIkfRAAdFAK4Zr4xnBqDqggivqFhWqycFhXS6v7VnJx3BC7CIqbFsWDl+wYcddHs
	 e+SJm4Ghp607vk5AybWRRnXFh/JTWAeCwgJx9puRHwsnKY4IGdSxJRiTJY+b9gJImlrvD
	 ARKW7LUOzcvVGBx04dC7HIT61CqkC25OwYLVggtLXNBYunZz4KdOu0CjgaPjbt3CzFhaM
	 dIEe61ccN57MoZ/SYHzOeVQSSgo9jw5OFDYH+f58zYRjo7m8TILChorIOkPd2+Ol3Eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797543336;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=AN4zK4kc+oQ46q6KWqIMiWJhzA0wP6t/VMvLWQouYT8=;
	b=B/WHUB7fS8YuC+j12wdmaLm/ktunHCSs4ebjd70EFXm5VtxUYH0ak4i+KQXXO1W+M0av
	 kS4im1cJ1GXZ70xUL9aaQdM+ibuypmDlq/Uj7hTALb74TeGfP8iCIY0W05HdyVqwzOsvk
	 5kFGuuVKNveks16kf/6F0RDlvWaNNrbej0OY/TLg7Oe7ub1R7Y+LhgfxPetQa/UeVrrIN
	 PoqLV8TSLi8m2aAVYLSK2lz0WiF6RG+8tdOqnObicT33Z3HE2/PdleiYsw5Gw+A4RbtbS
	 KPP0VnAaNOWg6MtcWlKPnwM3mKil/1TfPl1/b687ge/xdGJRpphpMWZaNoW6lngrPuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rbox.co;
	spf=pass smtp.mailfrom=rbox.co;
	dkim=pass header.d=rbox.co header.i=@rbox.co header.a=rsa-sha256 header.s=selector1 header.b=KmhvRqug;
	arc=none smtp.remote-ip=185.226.149.38
Received: from mailtransmit05.runbox.com (mailtransmit05.runbox.com [185.226.149.38])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94E93606A329;
	Thu, 17 Dec 2026 21:35:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94E93606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rbox.co
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rbox.co
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rbox.co header.i=@rbox.co header.a=rsa-sha256 header.s=selector1 header.b=KmhvRqug
Received: from mailtransmit03.runbox ([10.9.9.163] helo=aibo.runbox.com)
	by mailtransmit05.runbox.com with esmtps  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256
	(Exim 4.93)
	(envelope-from <mhal@rbox.co>)
	id 1xeJ8I-00AnEV-5d; Thu, 17 Dec 2026 22:35:26 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=rbox.co;
	s=selector1; h=Cc:To:In-Reply-To:References:Message-Id:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From;
	bh=AN4zK4kc+oQ46q6KWqIMiWJhzA0wP6t/VMvLWQouYT8=; b=KmhvRqugZD7qnD5G4RIHomBFPL
	GPTAcRVA9qPL4XKLGHM9qzdjthhLwJQEZtdhlTqjADjotymDyt4glaVahLqjc118HrqJtgikVP1Ih
	BU/Lu3yUtTkLawU6xHf8HAGmAFDYRIt197Ik2LD8alvvzfcENxN01KwxUvp97UQ8DRkJa5xbTwwcD
	mgtFcYZPtjxFJyWvaCSiORPK0/MLMGpZ1o/9v3BGia2A0WnSHsue/55b+ab0l0MUbgO0ExJsjn0IH
	+f8S3LNYnFXtZw34hLKLS6XAypWKWgomwgJjU9AoqC/DbBRXGNbDT4oqc/LxkvElnLP8Mx839E3sV
	FLVeiYwA==;
Received: from [10.9.9.74] (helo=submission03.runbox)
	by mailtransmit03.runbox with esmtp (Exim 4.86_2)
	(envelope-from <mhal@rbox.co>)
	id 1xeJ8B-0006Di-Mw; Thu, 17 Dec 2026 22:35:19 +0100
Received: by submission03.runbox with esmtpsa  [Authenticated ID (604044)]  (TLS1.2:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
	(Exim 4.95)
	id 1xeJ7y-00EENI-EL;
	Thu, 17 Dec 2026 22:35:06 +0100
From: Michal Luczaj <mhal@rbox.co>
Date: Thu, 17 Dec 2026 22:33:47 +0100
Subject: [PATCH net v2 3/5] selftests/vsock: parametrize
 __test_loopback_two_netns()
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
Message-Id: <20261217-vsock-ns-loopback-seqpack-v2-3-27b740ab40e6@rbox.co>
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

Let socat run with a caller-supplied socket type specifier.

Signed-off-by: Michal Luczaj <mhal@rbox.co>
---
 tools/testing/selftests/vsock/vmtest.sh | 23 ++++++++++++++++++++---
 1 file changed, 20 insertions(+), 3 deletions(-)

diff --git a/tools/testing/selftests/vsock/vmtest.sh b/tools/testing/selftests/vsock/vmtest.sh
index 48440ca32e9e..656cba242414 100755
--- a/tools/testing/selftests/vsock/vmtest.sh
+++ b/tools/testing/selftests/vsock/vmtest.sh
@@ -1118,9 +1118,10 @@ test_ns_diff_local_vm_connect_to_local_host_fails() {
 	return "${KSFT_FAIL}"
 }
 
-__test_loopback_two_netns() {
+__test_loopback_two_netns_sotype() {
 	local ns0=$1
 	local ns1=$2
+	local socktype_arg=$3
 	local port=12345
 	local result
 	local pid
@@ -1130,12 +1131,16 @@ __test_loopback_two_netns() {
 	log_host "Launching socat in ns ${ns1}"
 	outfile=$(mktemp)
 
-	ip netns exec "${ns1}" socat VSOCK-LISTEN:"${port}" STDOUT > "${outfile}" 2>/dev/null &
+	ip netns exec "${ns1}" \
+		socat VSOCK-LISTEN:"${port},${socktype_arg}" STDOUT \
+		> "${outfile}" 2>/dev/null &
 	pid=$!
 	host_wait_for_listener "${ns1}" "${port}" "vsock"
 
 	log_host "Launching socat in ns ${ns0}"
-	echo TEST | ip netns exec "${ns0}" socat STDIN VSOCK-CONNECT:1:"${port}" 2>/dev/null
+	echo TEST | ip netns exec "${ns0}" \
+		socat STDIN VSOCK-CONNECT:1:"${port},${socktype_arg}" \
+		2>/dev/null
 	terminate_pids "${pid}"
 
 	result=$(cat "${outfile}")
@@ -1148,6 +1153,18 @@ __test_loopback_two_netns() {
 	return 1
 }
 
+__test_loopback_two_netns() {
+	local rc0
+
+	# SOCK_STREAM
+	# socat takes socktype as an integer, but its value for STREAM varies by
+	# arch (1 on most, 2 on MIPS). Omit it: that's socat's default anyway.
+	__test_loopback_two_netns_sotype "$@" ""
+	rc0=$?
+
+	return "$rc0"
+}
+
 test_ns_diff_global_to_local_loopback_local_fails() {
 	init_namespaces
 

-- 
2.56.1

