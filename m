Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.226.149.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797543336;
	b=REFPGxBmspJ+QpQaXQDxfcXcDx+JrUxwNn84m+QvUaBjkt2hgwMTpcoPOOA92Cv0ctNU
	 isSFwmTWcSh8svWoxr7zO+ZcZsImReAUA/gvAARAFZ9a/omyB21isj3j0ljpdY9HJb8Pc
	 1aHZXwaSaXkTDSBg5AGPTzTSMjGu9jsSNyM7sJAZwm1r2otL1JVJgFluswXPlMKAYfLwp
	 RMnxuUeGMEkukN40ECj8FZvGdW7VjqQrFmO2xwYHEvGmW+OCtQ1+4EmnrJsjLzE0CLqtI
	 xEDmi6YCfFgJDVcJg2mHYfIcIjynFAmxukNMWy9enoBGjkeLHz5E4gPcq6LaJvpj8Hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797543336;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=PA9SzI1TootKBXIVGm8F72mQhfPrRpJxRwMRShmmWC4=;
	b=DTLUCovZsMu+HyYF8CknpaAsRotdf+rhhc1t1ZtDH9ymqfK6L6PzVHgSr0Gi9NtQCPbt
	 swSjeq2UhsEFUSi/7CvYUs6NZpCwNLjp6R9Dyq8qL02F41chkXMz7HE+kEqZW6OGjEyrt
	 NvZjrODlWE4Tjr5rpGcOAa+KYGhwbNfqHMFbguqYPRduLxxksrbotlqMLSA+Ccj4uzu9Q
	 U91/oU3XScjZMOncm+L8yMXEQFJgT1eF9FcZ0JH3gcfyENyJRyLtThLcA7ETQFs7FMM25
	 zvNoswyogd8PTXgzxDdXPGKHo5y8Lxw7bbpN4JxJmc6rcc1rTMKCD5X9rq3Zpc1KwAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rbox.co;
	spf=pass smtp.mailfrom=rbox.co;
	dkim=pass header.d=rbox.co header.i=@rbox.co header.a=rsa-sha256 header.s=selector1 header.b=JBRVfvJc;
	arc=none smtp.remote-ip=185.226.149.37
Received: from mailtransmit04.runbox.com (mailtransmit04.runbox.com [185.226.149.37])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF3E7606A32E;
	Thu, 17 Dec 2026 21:35:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF3E7606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rbox.co
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rbox.co
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rbox.co header.i=@rbox.co header.a=rsa-sha256 header.s=selector1 header.b=JBRVfvJc
Received: from mailtransmit02.runbox ([10.9.9.162] helo=aibo.runbox.com)
	by mailtransmit04.runbox.com with esmtps  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256
	(Exim 4.93)
	(envelope-from <mhal@rbox.co>)
	id 1xeJ8N-00AbFx-6W; Thu, 17 Dec 2026 22:35:31 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=rbox.co;
	s=selector1; h=Cc:To:In-Reply-To:References:Message-Id:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From;
	bh=PA9SzI1TootKBXIVGm8F72mQhfPrRpJxRwMRShmmWC4=; b=JBRVfvJcsbMpOueAxoddyI9mzu
	MRE8jRHwfAJNYl7/gZq4AQLOyMcRWFAbGgFlE5a84NCqqbsq6vbeFHqh6ZaSz4sDWPptbhkeUWfBg
	0YLcRYYJ7hFEebxweU7NoxCeUngRCQLXodJo1cSOqqQ39oqUiGeBXPqZyRI5uOGp0cNY5bp7semR0
	5Ap+6sof2bevwYwK+7AsbpTzmXxBhQ3Lqmf0z4zgFgahm4LOQDt0mEv+RSpfY6c2PcCnjuMxKuIOZ
	FkTGgmzTX5pK27kZnPsm2sND9m1avkWYyNzANjJ27qRvNpjSdd7CWjUChlWXXyqK4Ym5i272zVv+N
	DV174q4w==;
Received: from [10.9.9.74] (helo=submission03.runbox)
	by mailtransmit02.runbox with esmtp (Exim 4.86_2)
	(envelope-from <mhal@rbox.co>)
	id 1xeJ8C-0001lI-QC; Thu, 17 Dec 2026 22:35:20 +0100
Received: by submission03.runbox with esmtpsa  [Authenticated ID (604044)]  (TLS1.2:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
	(Exim 4.95)
	id 1xeJ7z-00EENI-4v;
	Thu, 17 Dec 2026 22:35:07 +0100
From: Michal Luczaj <mhal@rbox.co>
Date: Thu, 17 Dec 2026 22:33:48 +0100
Subject: [PATCH net v2 4/5] selftests/vsock: simplify loopback tests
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
Message-Id: <20261217-vsock-ns-loopback-seqpack-v2-4-27b740ab40e6@rbox.co>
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

Let __test_loopback_two_netns() take the expected test result so the
passing and failing cases can share the logic. Fold in init_namespaces().

Reviewed-by: Stefano Garzarella <sgarzare@redhat.com>
Reviewed-by: Bobby Eshleman <bobbyeshleman@meta.com>
Signed-off-by: Michal Luczaj <mhal@rbox.co>
---
 tools/testing/selftests/vsock/vmtest.sh | 48 +++++++++------------------------
 1 file changed, 13 insertions(+), 35 deletions(-)

diff --git a/tools/testing/selftests/vsock/vmtest.sh b/tools/testing/selftests/vsock/vmtest.sh
index 656cba242414..a7ddf0837986 100755
--- a/tools/testing/selftests/vsock/vmtest.sh
+++ b/tools/testing/selftests/vsock/vmtest.sh
@@ -1154,65 +1154,43 @@ __test_loopback_two_netns_sotype() {
 }
 
 __test_loopback_two_netns() {
+	local exp_rc=$1
+	shift
 	local rc0
 
+	init_namespaces
+
 	# SOCK_STREAM
 	# socat takes socktype as an integer, but its value for STREAM varies by
 	# arch (1 on most, 2 on MIPS). Omit it: that's socat's default anyway.
 	__test_loopback_two_netns_sotype "$@" ""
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

