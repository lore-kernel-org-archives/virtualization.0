Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.226.149.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797350379;
	b=4eoyZwJShiG/NdcGwYaouU1pLd4jHCAvQ5rfJJeHVqicVjBmVTx18gpwoT5bLzVzh5lN
	 YTB/6lZf9MizMIpFnBocUE2wLsNNMxThv4yYFLNzhj9znNEZuxVeBJo3BBV0SVEjPznk6
	 JXJ8DLDoKGNBjQ0nPWHwF+Fi0U7338AEM6uncnTHZCVak73QpI3STa53KZHHwUFzoZp9K
	 SPStZwwAUkcRdROL0jgYgOECEdgRwrstFgO4U/O7OoEVfnAuXizWmWrChZbxM5Q3cZ2FG
	 AAFF2e6PzNUONyoBPZc5/Pxk30yEGhedbrZn3qnCuE1zvQxXjGnz13ulR5dkYJbrj1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797350379;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=sw93W1UzrdRxx81isZX+menz1bIYhgfjxKRt+axalMs=;
	b=teDBnDrKcf7CJx8W434q/WYOTrVmgfqnO3uN5c67cHVLi+LU03wtnyU3AScqAYUplSGm
	 LzOoIMSPZHRyFzI+UNLUlPwY3W3OxNdFM9iMQHuTdLsO6YO8r5wvZeccot8WtJD5xnxTe
	 206QgVx2Ds/EGSespCJKjArE+7A+EsuzEHSj0znE4EmGwlGj/I81OIniZwP/zXqvXP6rB
	 79goWgS/vDrMaoId6WDeUqdF88NCE8BNSxZjBFE5/sR5aTzg5Cth5ALzaDb82lmpcDpwN
	 3e8jIiXwHTntd38HoOF3iQNiOINVOmv9m9+P0CETYaV769PRY7sq6k0X/sN+iD0RSHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rbox.co;
	spf=pass smtp.mailfrom=rbox.co;
	dkim=pass header.d=rbox.co header.i=@rbox.co header.a=rsa-sha256 header.s=selector1 header.b=FTLFDHJ6;
	arc=none smtp.remote-ip=185.226.149.37
Received: from mailtransmit04.runbox.com (mailtransmit04.runbox.com [185.226.149.37])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC7B4606A337;
	Tue, 15 Dec 2026 15:59:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC7B4606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rbox.co
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rbox.co
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rbox.co header.i=@rbox.co header.a=rsa-sha256 header.s=selector1 header.b=FTLFDHJ6
Received: from mailtransmit02.runbox ([10.9.9.162] helo=aibo.runbox.com)
	by mailtransmit04.runbox.com with esmtps  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256
	(Exim 4.93)
	(envelope-from <mhal@rbox.co>)
	id 1xdUw5-0038UT-Ay; Tue, 15 Dec 2026 16:59:29 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=rbox.co;
	s=selector1; h=Cc:To:In-Reply-To:References:Message-Id:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From;
	bh=sw93W1UzrdRxx81isZX+menz1bIYhgfjxKRt+axalMs=; b=FTLFDHJ6hAxMLtD71ud8cROdKp
	fGVjqu1+DtaOweVOjbygvz//vG/hjaWtAPTWx1QC1ETXFaQJUHEVpNemJN8iJIeUaF3Ucg0W/BtM1
	RCGjMJlJXTW5lcPZlGJXXdUAOVbTYuFOAdZJGwvQKM1ZXcPGMYBoL/4HQ/fssaIK3mQox/J8ncv93
	KPNptB5m0vJmYeJWaUdhEMbREnmCPDB/roxauM2PIze2R98JlKWIv78PRHopFPNVVypNi4mH3FN2o
	NNvp1HBxiaYGvCza6veYJ7lqRnMVc0lMst6s4OCEVTXdObs452k2lCzDIPY6KP3djRVlYUUsxVo05
	3cSce08w==;
Received: from [10.9.9.72] (helo=submission01.runbox)
	by mailtransmit02.runbox with esmtp (Exim 4.86_2)
	(envelope-from <mhal@rbox.co>)
	id 1xdUvu-0006bP-SN; Tue, 15 Dec 2026 16:59:19 +0100
Received: by submission01.runbox with esmtpsa  [Authenticated ID (604044)]  (TLS1.2:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
	(Exim 4.95)
	id 1xdUvk-0050Zv-A6;
	Tue, 15 Dec 2026 16:59:08 +0100
From: Michal Luczaj <mhal@rbox.co>
Date: Tue, 15 Dec 2026 16:58:50 +0100
Subject: [PATCH net 3/4] selftests/vsock: simplify loopback tests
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
Message-Id: <20261215-vsock-ns-loopback-seqpack-v1-3-c9a98e4aeb34@rbox.co>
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

Let __test_loopback_two_netns() take the expected test result so the
passing and failing cases can share the logic. Fold in init_namespaces().

Signed-off-by: Michal Luczaj <mhal@rbox.co>
---
 tools/testing/selftests/vsock/vmtest.sh | 48 +++++++++------------------------
 1 file changed, 13 insertions(+), 35 deletions(-)

diff --git a/tools/testing/selftests/vsock/vmtest.sh b/tools/testing/selftests/vsock/vmtest.sh
index cc7e34f721b1..efa36f56d8ca 100755
--- a/tools/testing/selftests/vsock/vmtest.sh
+++ b/tools/testing/selftests/vsock/vmtest.sh
@@ -1151,62 +1151,40 @@ __test_loopback_two_netns_sotype() {
 
 __test_loopback_two_netns() {
 	local -r SOCK_STREAM=1
+	local exp_rc=$1
 	local rc0
 
+	init_namespaces
+	shift
+
 	__test_loopback_two_netns_sotype "$@" "$SOCK_STREAM"
 	rc0=$?
 
-	return "$rc0"
-}
-
-test_ns_diff_global_to_local_loopback_local_fails() {
-	init_namespaces
-
-	if ! __test_loopback_two_netns "global0" "local0"; then
+	if [[ "${rc0}" -eq "${exp_rc}" ]]; then
 		return "${KSFT_PASS}"
 	fi
 
 	return "${KSFT_FAIL}"
 }
 
-test_ns_diff_local_to_global_loopback_fails() {
-	init_namespaces
-
-	if ! __test_loopback_two_netns "local0" "global0"; then
-		return "${KSFT_PASS}"
-	fi
+test_ns_diff_global_to_local_loopback_local_fails() {
+	__test_loopback_two_netns 1 "global0" "local0"
+}
 
-	return "${KSFT_FAIL}"
+test_ns_diff_local_to_global_loopback_fails() {
+	__test_loopback_two_netns 1 "local0" "global0"
 }
 
 test_ns_diff_local_to_local_loopback_fails() {
-	init_namespaces
-
-	if ! __test_loopback_two_netns "local0" "local1"; then
-		return "${KSFT_PASS}"
-	fi
-
-	return "${KSFT_FAIL}"
+	__test_loopback_two_netns 1 "local0" "local1"
 }
 
 test_ns_diff_global_to_global_loopback_ok() {
-	init_namespaces
-
-	if __test_loopback_two_netns "global0" "global1"; then
-		return "${KSFT_PASS}"
-	fi
-
-	return "${KSFT_FAIL}"
+	__test_loopback_two_netns 0 "global0" "global1"
 }
 
 test_ns_same_local_loopback_ok() {
-	init_namespaces
-
-	if __test_loopback_two_netns "local0" "local0"; then
-		return "${KSFT_PASS}"
-	fi
-
-	return "${KSFT_FAIL}"
+	__test_loopback_two_netns 0 "local0" "local0"
 }
 
 test_ns_same_local_host_connect_to_local_vm_ok() {

-- 
2.56.1

