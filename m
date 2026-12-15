Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.226.149.38
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797350376;
	b=B88qojkFlRRFvyIMxCSy4Hkrkk+nY8bUxmZv+vSDP2fIuO2QGD5qDptwuCyx0j/vTgK9
	 6sQr15qqhZl6S1UWPCXRPqPNL4ftNFQJwvR/7itNR0xC86rmhiGRx6bpz7V0Ew9b2CFgl
	 Cn9EVBc5hkUoSl598Ohee6nFChDUVV3YdUg4lGACP4ZZdGfpOPLHq533+C1Jp9JHV5TqD
	 WQPy/MTy49ZNnewJ2ohr1eB0vWJqP3yhgwxbz/kIE2guI0hkf3aUMor6eQP6NS7TcGXME
	 rIFfLh89ApKayjvQJdCD3vdiKUH1E/o4XY3UW41N8vcfJyM/U1LXizEr7nzouMdv7tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797350376;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=MwS8uYa/yF/EFvDJsHmEgaoi3Xw3kFMskbcdOEoCtzk=;
	b=5G2hAH6k7LmbT3AKzHqkfQlXMMvaUqsSnqc/tYP5SWgeUMBRtwdouWR1El3OKSLO3GpW
	 W/IioJd01da2wgxWpddobY4seK1XAVXf4QPNaFRo1lWuvQqioZSl6bBMbtqVIh1mauP4h
	 QwiLwmbZgZOPCG2xoRRgWD+LUEUeh+BI0PkPcSbEijhzm4QRkBcSH9vXLPIzCMEbqc18/
	 p1rubb3rA7k8CmDc5UE6G3m1jJ9LZN7OsKirsqKYG7oh/Ry291VG8Tq17YnfVSTyqUSQS
	 Vu60mZvc3XRuGcYtNzFVHoAPBkARmwQZx4RVPMjS7UaSbczC894cXfzXHEg49EKyTiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rbox.co;
	spf=pass smtp.mailfrom=rbox.co;
	dkim=pass header.d=rbox.co header.i=@rbox.co header.a=rsa-sha256 header.s=selector1 header.b="jM/9RECs";
	arc=none smtp.remote-ip=185.226.149.38
Received: from mailtransmit05.runbox.com (mailtransmit05.runbox.com [185.226.149.38])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83399606A336;
	Tue, 15 Dec 2026 15:59:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83399606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rbox.co
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rbox.co
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rbox.co header.i=@rbox.co header.a=rsa-sha256 header.s=selector1 header.b=jM/9RECs
Received: from mailtransmit02.runbox ([10.9.9.162] helo=aibo.runbox.com)
	by mailtransmit05.runbox.com with esmtps  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256
	(Exim 4.93)
	(envelope-from <mhal@rbox.co>)
	id 1xdUw1-003JF7-CK; Tue, 15 Dec 2026 16:59:25 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=rbox.co;
	s=selector1; h=Cc:To:In-Reply-To:References:Message-Id:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From;
	bh=MwS8uYa/yF/EFvDJsHmEgaoi3Xw3kFMskbcdOEoCtzk=; b=jM/9RECsNixNi8qXmoHJauH3DY
	OHBAPi2dlbUWbMW3wykkqHz9KIcQwKSBdeqIKrnynhnSFn14UFTcQ1BySivYyfzLi9bSZVR3nyXFz
	b+oxyeU7/0boYJjesIrzCcvjl7KI2pRHLjEc1BOy/aMcQWXuMz/1HqeX+5uDU+hV4qBsdn7/2HC4h
	k9rleLxGs2C+jSk4cHtOWAp90Np/c3tSBqL/MGoGixeEh2e3KYMn7eK9TRWZLaTc+7eUSBu4BZOjC
	Pyq3Ov/oDwXdxlcHHSFU44UEDIMvR/sLbzQWFxzDDjkxeuHkT+hoET1WDuE8ClLs0e1CAGKTTD4nS
	PbSDxj7A==;
Received: from [10.9.9.72] (helo=submission01.runbox)
	by mailtransmit02.runbox with esmtp (Exim 4.86_2)
	(envelope-from <mhal@rbox.co>)
	id 1xdUvv-0006bT-2E; Tue, 15 Dec 2026 16:59:19 +0100
Received: by submission01.runbox with esmtpsa  [Authenticated ID (604044)]  (TLS1.2:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
	(Exim 4.95)
	id 1xdUvl-0050Zv-29;
	Tue, 15 Dec 2026 16:59:09 +0100
From: Michal Luczaj <mhal@rbox.co>
Date: Tue, 15 Dec 2026 16:58:51 +0100
Subject: [PATCH net 4/4] selftests/vsock: extend loopback tests with
 SEQPACKET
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
Message-Id: <20261215-vsock-ns-loopback-seqpack-v1-4-c9a98e4aeb34@rbox.co>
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

Test both SOCK_STREAM and _SEQPACKET.

Signed-off-by: Michal Luczaj <mhal@rbox.co>
---
 tools/testing/selftests/vsock/vmtest.sh | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/tools/testing/selftests/vsock/vmtest.sh b/tools/testing/selftests/vsock/vmtest.sh
index efa36f56d8ca..761751fd8413 100755
--- a/tools/testing/selftests/vsock/vmtest.sh
+++ b/tools/testing/selftests/vsock/vmtest.sh
@@ -1151,16 +1151,19 @@ __test_loopback_two_netns_sotype() {
 
 __test_loopback_two_netns() {
 	local -r SOCK_STREAM=1
+	local -r SOCK_SEQPACKET=5
 	local exp_rc=$1
-	local rc0
+	local rc0 rc1
 
 	init_namespaces
 	shift
 
 	__test_loopback_two_netns_sotype "$@" "$SOCK_STREAM"
 	rc0=$?
+	__test_loopback_two_netns_sotype "$@" "$SOCK_SEQPACKET"
+	rc1=$?
 
-	if [[ "${rc0}" -eq "${exp_rc}" ]]; then
+	if [[ "${rc0}" -eq "${rc1}" ]] && [[ "${rc0}" -eq "${exp_rc}" ]]; then
 		return "${KSFT_PASS}"
 	fi
 

-- 
2.56.1

