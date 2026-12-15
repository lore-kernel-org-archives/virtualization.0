Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.226.149.38
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797350376;
	b=3JG1Wf3Z7EAu3VIlpY3q3ebSR0It1kidtS+XAyvkgkDAhT6gfUc9sWoK+ClHhz5Kw+M0
	 tRsUY77a4aBFiQiW/KKUE34v5akhD3/PJcj9pXeDkIwwnOPVg3jMCaA+7iADOSvvHw8IW
	 pTumxdPn/daEbsJGFDCcoWenqSsvsZ89RLxzf68964UVekU9zze1Zhtc2yW6q8NqyYY4d
	 1Gp4a5qbUxSs5f+X8NaoiEChHrpT5BlFOZEKvLQaq1Q72rBtpVOW6CQ02hi24OjdeSqpf
	 wAm3aCPNGmdxogBs68uUNCTcxp7tNF1mY9sxCLrIjdTpgcSgARulGME1bA3G6VOEKAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797350376;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=QuMoTD98TtWM5nXO55Cxuz3Z9UW2+WoIrIJ7F8Nuvc0=;
	b=urToalZ2ALtXQ4LQjdbINXuLL5QZzwVqTWeceWqX+Ie2+g8x8dunVadsUEWZK4DOhFA8
	 6ohfemAVuhj/vMb4RF9hSLIHOZb/Sj7eq9wsQnPrkgFJRU+WVuEqRjx9NJd1AFE5IsyH8
	 By1Il1B83hgAvbpG5k7eDTe/NdqTqOaFjWvMJtUF/UlKld3kNdYR7IbnvLjGG7CZ0oAc3
	 9BlV65pNbBn83pke9UFdWREGwtsWQzVesabg6vj1Ahhj1bMAEQBXxi25FZ4M6K2i4+CTr
	 SD9bqTvX47yo+XouWXtMNtk0DkEfxhdfVN49VQb4TcIqbvxQkYarwnt68lS7lWw0qxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rbox.co;
	spf=pass smtp.mailfrom=rbox.co;
	dkim=pass header.d=rbox.co header.i=@rbox.co header.a=rsa-sha256 header.s=selector1 header.b=KaHH9BgN;
	arc=none smtp.remote-ip=185.226.149.38
Received: from mailtransmit05.runbox.com (mailtransmit05.runbox.com [185.226.149.38])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8345D606A337
	for <virtualization@lists.linux.dev>; Tue, 15 Dec 2026 15:59:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8345D606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rbox.co
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rbox.co
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rbox.co header.i=@rbox.co header.a=rsa-sha256 header.s=selector1 header.b=KaHH9BgN
Received: from mailtransmit03.runbox ([10.9.9.163] helo=aibo.runbox.com)
	by mailtransmit05.runbox.com with esmtps  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256
	(Exim 4.93)
	(envelope-from <mhal@rbox.co>)
	id 1xdUw1-003JF8-IR; Tue, 15 Dec 2026 16:59:25 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=rbox.co;
	s=selector1; h=Cc:To:In-Reply-To:References:Message-Id:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From;
	bh=QuMoTD98TtWM5nXO55Cxuz3Z9UW2+WoIrIJ7F8Nuvc0=; b=KaHH9BgN2jdg52eBZOmbyma1K1
	NhMbnUshlzRPUIWwT71om0DihxqA9adaCpAutP/8wZ6k+z7A014OFxgTZCc/VWomNhcGlRdDmDuMg
	114oTM11o6sA41bQuewBm1iZw8fbdpIwKsxHXD59Xxme0AGVRlSU+IlDQsf3C447bHepjiJIghdUn
	C04rVWLyIpK70ALjScS+w8V7L7UsWyFnbzUvy2pykr+KtVqvDgzTm29ZrCQZrc6jeEH7MCIjrwa0a
	Xm3aMXuV2TIO8TcvnzePiKgdIoj+rKqll5Cz0yqr2eFdNjZY8PKT44vo8TtaFOseLKT+6FdxSyatH
	scnLkiqw==;
Received: from [10.9.9.72] (helo=submission01.runbox)
	by mailtransmit03.runbox with esmtp (Exim 4.86_2)
	(envelope-from <mhal@rbox.co>)
	id 1xdUvv-0007pp-8p; Tue, 15 Dec 2026 16:59:19 +0100
Received: by submission01.runbox with esmtpsa  [Authenticated ID (604044)]  (TLS1.2:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
	(Exim 4.95)
	id 1xdUvj-0050Zv-HM;
	Tue, 15 Dec 2026 16:59:07 +0100
From: Michal Luczaj <mhal@rbox.co>
Date: Tue, 15 Dec 2026 16:58:49 +0100
Subject: [PATCH net 2/4] selftests/vsock: parametrize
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
Message-Id: <20261215-vsock-ns-loopback-seqpack-v1-2-c9a98e4aeb34@rbox.co>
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

Run socat with a caller-supplied socket type rather than the default
SOCK_STREAM.

Signed-off-by: Michal Luczaj <mhal@rbox.co>
---
 tools/testing/selftests/vsock/vmtest.sh | 21 ++++++++++++++++++---
 1 file changed, 18 insertions(+), 3 deletions(-)

diff --git a/tools/testing/selftests/vsock/vmtest.sh b/tools/testing/selftests/vsock/vmtest.sh
index e92a5a81539a..cc7e34f721b1 100755
--- a/tools/testing/selftests/vsock/vmtest.sh
+++ b/tools/testing/selftests/vsock/vmtest.sh
@@ -1114,9 +1114,10 @@ test_ns_diff_local_vm_connect_to_local_host_fails() {
 	return "${KSFT_FAIL}"
 }
 
-__test_loopback_two_netns() {
+__test_loopback_two_netns_sotype() {
 	local ns0=$1
 	local ns1=$2
+	local sotype=$3
 	local port=12345
 	local result
 	local pid
@@ -1126,12 +1127,16 @@ __test_loopback_two_netns() {
 	log_host "Launching socat in ns ${ns1}"
 	outfile=$(mktemp)
 
-	ip netns exec "${ns1}" socat VSOCK-LISTEN:"${port}" STDOUT > "${outfile}" 2>/dev/null &
+	ip netns exec "${ns1}" \
+		socat VSOCK-LISTEN:"${port},socktype=${sotype}" STDOUT \
+		> "${outfile}" 2>/dev/null &
 	pid=$!
 	host_wait_for_listener "${ns1}" "${port}" "vsock"
 
 	log_host "Launching socat in ns ${ns0}"
-	echo TEST | ip netns exec "${ns0}" socat STDIN VSOCK-CONNECT:1:"${port}" 2>/dev/null
+	echo TEST | ip netns exec "${ns0}" \
+		socat STDIN VSOCK-CONNECT:1:"${port},socktype=${sotype}" \
+		2>/dev/null
 	terminate_pids "${pid}"
 
 	result=$(cat "${outfile}")
@@ -1144,6 +1149,16 @@ __test_loopback_two_netns() {
 	return 1
 }
 
+__test_loopback_two_netns() {
+	local -r SOCK_STREAM=1
+	local rc0
+
+	__test_loopback_two_netns_sotype "$@" "$SOCK_STREAM"
+	rc0=$?
+
+	return "$rc0"
+}
+
 test_ns_diff_global_to_local_loopback_local_fails() {
 	init_namespaces
 

-- 
2.56.1

