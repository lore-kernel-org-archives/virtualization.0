Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.145.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796692774;
	b=ay9Qra/y0TrCbrb/ygolVHQAiumpttwW/FVNZjtqNVGbkT6IwdHjpvpnVhgboYxIpKoY
	 zQlfFXkQunhe5o4I1qGsIlb3vz3rXaMKfEBpDy9rANyLa0IrPh1Nr+JXG+x1mK73ebCsq
	 OwzkzXY1CR7f86TpVmWS+8tkMM3XF4jMC5SirmR3JJNcN72dEaCIEoa89Uep+HIf+TR37
	 /V+8cH60B9vpsMjnZVk4dpz/m5MHaoWy6nGgM4nEDVlbY8HHzQ8gtpTy2xEnxCiUmUhvd
	 Z+LhtmEbnjREZ7HEFUsNbhxQiW+rX3xEzYLz8mYMMuuyLvDvSmTOA92hNa0wD/AkMAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796692774;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-ID:References:In-Reply-To:To:CC:X-Mailer:X-Originating-IP:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version;
	bh=RRqA8SGLlFICzD1HFgn/QcXAa9aJE2TiPgnOZQWWCdw=;
	b=Bz9BngN/4A7zINn+4Wl3PrTDCzypmzvd54gfuVkpDOEpQECzVJikaLiZ5Vx8IM5Wjmy3
	 w55HY0dcXkl/kHT2Odzzjo77XNP0RipKIrvpOX1J2YkiHIFLsT6jn0Y/veVgB4zffnzQ8
	 aOlvIqCpzLjI9lzSM0YDcMIrVAgpC/epsjhLyqt8ysBNfmHnch9w0f31TpCpF8rSwCXyG
	 7gHIyd0CyBva8ngvbgXv4RyyOjUg8NftVfr8L+/WaLf9mnYmNM6v/OjjTn5RTVFK5/ACM
	 QPOnr4bvSvlNfimCkqHlZLFaIaC5z0suJwNfqvSUFtO8gdyNCX/o2ghxya3dGG39vmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b="H/Oy2Lpk";
	arc=none smtp.remote-ip=67.231.145.42
Received: from mx0a-00082601.pphosted.com (mx0a-00082601.pphosted.com [67.231.145.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF356606A31D
	for <virtualization@lists.linux.dev>; Tue,  8 Dec 2026 01:19:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF356606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=H/Oy2Lpk
Received: from pps.filterd (m0044012.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7JWKs21637492;
	Mon, 7 Dec 2026 17:19:30 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=RRqA8SGLlFICzD1HFgn/QcXAa9aJE2TiPgnOZ
	QWWCdw=; b=H/Oy2LpkjCtgxOWMlEpycWvYx/Hqk5CSLKgn54qb5RGME7+5mR1/0
	7YbxYuPAKmbcR7cCg3okeiBwga7XFrZJG+iw9WsZUYF1ar8DYS/IAExZ6L35CDhj
	XuxFrCwAx20uOl7lrtZLG85jphsb8TG9r4yIrQg1jIywVleRL5Y5K9FWp5DS+4aX
	rFgn9qNNqSK43gja1HywI0hTHNwQkD2qQSHrZtfiATZO6M3R9VWN8ATcmBuvMjYy
	Tmjymz+WhIjIbRfBwmhWvSP24p6Fwe0nokOYu7keDpDSuPrBIPa5nctEqeNkaoBo
	qdZK4S0yRC/PJWcOlUj9xn5AVozMuoEMA==
Received: from mail.thefacebook.com ([163.114.134.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jch61whay-4
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT);
	Mon, 07 Dec 2026 17:19:29 -0800 (PST)
Received: from localhost (2620:10d:c085:108::4) by mail.thefacebook.com
 (2620:10d:c08b:78::2ac9) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.2.2562.57; Tue, 8 Dec
 2026 01:19:29 +0000
From: Bobby Eshleman <bobbyeshleman@meta.com>
Date: Mon, 7 Dec 2026 17:19:14 -0800
Subject: [PATCH net-next 2/3] selftests/vsock: use virtme-ng's ssh server
 on virtme-ng >= 1.41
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
Message-ID: <20261207-vsock-vmtest-vng-v1-2-8eea9c753c97@meta.com>
References: <20261207-vsock-vmtest-vng-v1-0-8eea9c753c97@meta.com>
In-Reply-To: <20261207-vsock-vmtest-vng-v1-0-8eea9c753c97@meta.com>
To: Stefano Garzarella <sgarzare@redhat.com>, Shuah Khan <shuah@kernel.org>
CC: <virtualization@lists.linux.dev>, <netdev@vger.kernel.org>,
        <linux-kselftest@vger.kernel.org>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        "Paolo
 Abeni" <pabeni@redhat.com>,
        Willem de Bruijn <willemb@google.com>,
        "Bobby
 Eshleman" <bobbyeshleman@meta.com>
X-Mailer: b4 0.14.3
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAwNCBTYWx0ZWRfX4iy5tx8iWhf8
 Ct2yE9FQqfhV82xI2TBFOoO3Nsu7JwLPe4Gns4FUHJPfp2qW9vPh1s+/TwnwXZGY5Y5JwN4/yAz
 GKRLgBp8RnHwh/ROoh1FJHbLbDhMr3FLRcj4BVyWNUZSpDUctkJLNjYPSm8q68AO4S+HVAZFU5o
 xgJdw9cVcm5+iMZ4c8FQoXK+EMYSKmsxFWAosdwIGWP+Eg713e1H79rGCcarw3ZaCeUw3gkDufz
 5XJGZ1L6PksQiRklgiKwHOK48JX2DPFmSL9GykQtadLParZg8LJSvMmNozsayLD+22TAjnd6HCs
 36yAH3C9A8bnNH4CcMFREv9oSR4rNeotJw/Y2v75eRYSBeVdZsTZ/YzpHN3fei7jkEml1A7lIVe
 Ydd+D+gPh1Bf4FzJLMZJ0PL/qk3c1kOy0wyGI3QxT1F6sTxNrdqZEzV31gY0Phcd8sLtZwEMzTA
 eLt1aiyydlyuVeX3VuQ==
X-Proofpoint-ORIG-GUID: -RlkLOZxR-ZuKvoUHsIZ6G78NJoVASvA
X-Authority-Analysis: v=2.4 cv=aoQnmiZV c=1 sm=1 tr=0 ts=6b175b21 cx=c_pps
 a=CB4LiSf2rd0gKozIdrpkBw==:117 a=CB4LiSf2rd0gKozIdrpkBw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=7x6HtfJdh03M6CCDgxCd:22 a=PAz_-FQ8hEVmOPYdF0yf:22 a=NEAV23lmAAAA:8
 a=VabnemYjAAAA:8 a=DiIXeR-xau0GEiXuRxQA:9 a=QEXdDO2ut3YA:10
 a=gKebqoRLp9LExxC7YDUY:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAwNCBTYWx0ZWRfX+W2I5SS/O0RD
 kIBgPOYE9CxSLbAiSZqOwU2/gBSELpjSZfaXIK5+Fzi5MJKCfEGMHB6q8fMEo3lkp8HYpgUNAWK
 DBTRwbVHjTVXl1GiWnNnunro1YPgzeo=
X-Proofpoint-GUID: -RlkLOZxR-ZuKvoUHsIZ6G78NJoVASvA
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01

vmtest.sh doesn't work with virtme-ng 1.41 and later.  It sets up guest
ssh using virtme-ng's private virtme_ssh_* cmdline variables, which 1.41
changed, so no sshd starts in the guest and every VM test times out
waiting for ssh.

To support 1.41 and later, let virtme-ng set up ssh with "--ssh
--ssh-tcp".  virtme-ng 1.41 also attaches the ssh forward to the user
netdev (https://github.com/arighi/virtme-ng/pull/441), so the
vsock_test control port can use its own slirp network without an IP
clash.  Older versions keep the existing path.

Signed-off-by: Bobby Eshleman <bobbyeshleman@meta.com>
---
 tools/testing/selftests/vsock/vmtest.sh | 48 ++++++++++++++++++++++++++-------
 1 file changed, 38 insertions(+), 10 deletions(-)

diff --git a/tools/testing/selftests/vsock/vmtest.sh b/tools/testing/selftests/vsock/vmtest.sh
index 46232c883f43..ecc120660861 100755
--- a/tools/testing/selftests/vsock/vmtest.sh
+++ b/tools/testing/selftests/vsock/vmtest.sh
@@ -29,12 +29,8 @@ readonly WAIT_QEMU=5
 readonly PIDFILE_TEMPLATE=/tmp/vsock_vmtest_XXXX.pid
 declare -A PIDFILES
 
-# virtme-ng offers a netdev for ssh when using "--ssh", but we also need a
-# control port forwarded for vsock_test.  Because virtme-ng doesn't support
-# adding an additional port to forward to the device created from "--ssh" and
-# virtme-init mistakenly sets identical IPs to the ssh device and additional
-# devices, we instead opt out of using --ssh, add the device manually, and also
-# add the kernel cmdline options that virtme-init uses to setup the interface.
+# virtme-ng < 1.41 only: "--ssh" cannot coexist with the vsock_test port
+# forward (see use_vng_ssh()), so set up the netdev and ssh cmdline by hand.
 readonly QEMU_TEST_PORT_FWD="hostfwd=tcp::${TEST_HOST_PORT}-:${TEST_GUEST_PORT}"
 readonly QEMU_SSH_PORT_FWD="hostfwd=tcp::${SSH_HOST_PORT}-:${SSH_GUEST_PORT}"
 readonly KERNEL_CMDLINE="\
@@ -350,6 +346,14 @@ vng_version() {
 	vng --version | awk '{print $2}'
 }
 
+# Before virtme-ng 1.41, "--ssh" added a netdev that virtme-init gave the same
+# IP as the vsock_test netdev.  1.41 attaches the ssh forward to the "--network
+# user" netdev instead, and changes the virtme_ssh_* cmdline that the manual
+# setup uses.  See https://github.com/arighi/virtme-ng/pull/441.
+use_vng_ssh() {
+	! version_lt "$(vng_version)" "1.41"
+}
+
 check_vng() {
 	local version
 
@@ -462,11 +466,17 @@ vng_dry_run() {
 vm_start() {
 	local pidfile=$1
 	local ns=$2
+	local test_net_guest="10.0.3.15"
+	local test_net_host="10.0.3.2"
+	local test_net="10.0.3.0/24"
 	local logfile=/dev/null
 	local verbose_opt=""
+	local -a vng_opts=()
 	local kernel_opt=""
 	local qemu_opts=""
 	local ns_exec=""
+	local netdev=""
+	local vng_home
 	local qemu
 
 	qemu=$(command -v "${QEMU}")
@@ -476,9 +486,27 @@ vm_start() {
 		logfile=/dev/stdout
 	fi
 
+	if use_vng_ssh; then
+		# Let virtme-ng set up ssh and its 10.0.2.0/24 netdev, and give
+		# the vsock_test control port a separate slirp network.
+		vng_home="${TEST_HOME}"
+		vng_opts=(--network user --ssh "${SSH_HOST_PORT}" --ssh-tcp
+			  --rwdir="${TEST_HOME}")
+
+		netdev="user,id=test,net=${test_net}"
+		netdev+=",host=${test_net_host},dhcpstart=${test_net_guest}"
+		netdev+=",hostfwd=tcp:127.0.0.1:${TEST_HOST_PORT}"
+		netdev+="-${test_net_guest}:${TEST_GUEST_PORT}"
+	else
+		vng_home="${HOME}"
+		vng_opts=(--append "${KERNEL_CMDLINE}")
+		netdev="user,id=test,${QEMU_TEST_PORT_FWD}"
+		netdev+=",${QEMU_SSH_PORT_FWD}"
+	fi
+
 	qemu_opts="\
-		 -netdev user,id=n0,${QEMU_TEST_PORT_FWD},${QEMU_SSH_PORT_FWD} \
-		 -device virtio-net-pci,netdev=n0 \
+		 -netdev ${netdev} \
+		 -device virtio-net-pci,netdev=test \
 		 -device vhost-vsock-pci,guest-cid=${VSOCK_CID} \
 		--pidfile ${pidfile}
 	"
@@ -497,7 +525,7 @@ vm_start() {
 		ns_exec="ip netns exec ${ns}"
 	fi
 
-	${ns_exec} vng \
+	HOME="${vng_home}" ${ns_exec} vng \
 		--run \
 		${kernel_opt} \
 		${verbose_opt} \
@@ -507,7 +535,7 @@ vm_start() {
 		--qemu-opts="${qemu_opts}" \
 		--qemu="${qemu}" \
 		--user root \
-		--append "${KERNEL_CMDLINE}" \
+		"${vng_opts[@]}" \
 		&> ${logfile} &
 
 	timeout "${WAIT_QEMU}" \

-- 
2.53.1-Meta

