Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.153.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797305027;
	b=UeJBLGnVGpzyIfrJ4fBkN8eeiphApNfBCrxIm054eBgPL6bLXVosFWq3OdtdWafRcAxJ
	 1fa+1GShs1NCLNtatVG3OYgH4AWxQ0DAPJw4diN9OrxfYIJxU/Ttm8GkWCH4DD1c4Okem
	 Qc/H8PWaSfxaMvG4wJsRC91JEjWhm2dM9L2Nl7bEFkg93pwaZESMdjtymfgtJNU7JYYji
	 ft5467ysFTvKUAeM1qcDJH9B0sfvCUCoRUS3LUPpaPEE3JMZYcG0iMl5Xkx3gfVVOwp0k
	 IArG5z7wkZuLgijmsPztXwCZyQxFtZU6Qtjmpi2Scgrzdo4bWdoVEFLpwn4EbI2CuKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797305027;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-ID:References:In-Reply-To:To:CC:X-Mailer:X-Originating-IP:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version;
	bh=2iibVijseR+7uQ3smoKtp2N3vZ1YsAGPpZ3Rsm3KKXs=;
	b=HiWbSYbx/OJe5aBJn+HNmDQAZXCJFjQx3f/sPpMkU3o1pFrUr1kDy8D5Smm6saYcVTbm
	 2L6TQ+ZhPo2XVpaKEHVPqkH8F6CVln4osbUgbVfywKL8DHrW+zbc3ee2PEHNL9ckHALsd
	 dJLkngZjO8rVsGdpe1zbkm/g51bpXgpZTaVQ84ykIEDF9Pee4iLSb2ZiMTkOJkInZyM4C
	 ntfsOWmRw6iRbkvpyuxhX4Cxldjs2850Wn2yj+NdBASLAaOGJUra6v/6TUuddrohUWA1X
	 ThnwlhiwZDG7EyOpFNT2ZVIITm/CmQ7w0xKuiJd97qd2BJpdpH6c0jpNRyrCeAKaJ8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=nZEtd0f2;
	arc=none smtp.remote-ip=67.231.153.30
Received: from mx0b-00082601.pphosted.com (mx0b-00082601.pphosted.com [67.231.153.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A531606A31D
	for <virtualization@lists.linux.dev>; Tue, 15 Dec 2026 03:23:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A531606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=nZEtd0f2
Received: from pps.filterd (m0528004.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF3Ihkf1461333;
	Mon, 14 Dec 2026 19:21:27 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=2iibVijseR+7uQ3smoKtp2N3vZ1YsAGPpZ3Rs
	m3KKXs=; b=nZEtd0f2z7aMNNz/MYDoAL4CLu1/RHwEu91jvqMIt73mBaLXgTL+n
	CqbNQ0wrDUQ9h/UiKE0sFxpWskKuZhBZDAFBJKmzlJK4HikrGcIzKrBuXECtIGfa
	ubZZDiaQFnGEFXgkmiXa4MBOdaD7lMN5pvnNyVbdB5PsPFn8gC+APltq+OoiGktv
	QAV9YSL6M2Yb5PyMGrpQhKqXe4ql3i9oI+w9HbN2h77zfN1PJwU+XAbkMBx/gtkj
	t3bAFp4WJ1WYpNPWNz0PEHT3WTwQM7P4+XhAfdofEtpLPFPcPx0Rlq/N8TIhRDR3
	+6c+5tXV/5Q7EKGMTiReiBKglxGBqtS2Q==
Received: from maileast.thefacebook.com ([163.114.135.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jhrshttfd-2
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT);
	Mon, 14 Dec 2026 19:21:27 -0800 (PST)
Received: from localhost (2620:10d:c0a8:1b::30) by mail.thefacebook.com
 (2620:10d:c0a9:6f::237c) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.2.2562.57; Tue, 15 Dec
 2026 03:21:26 +0000
From: Bobby Eshleman <bobbyeshleman@meta.com>
Date: Mon, 14 Dec 2026 19:21:01 -0800
Subject: [PATCH net-next v9 7/7] selftests/vsock: test the netns assign
 privilege checks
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
Message-ID: <20261214-vsock-guest-ns-v9-7-6b4dce2b822a@meta.com>
References: <20261214-vsock-guest-ns-v9-0-6b4dce2b822a@meta.com>
In-Reply-To: <20261214-vsock-guest-ns-v9-0-6b4dce2b822a@meta.com>
To: Stefano Garzarella <sgarzare@redhat.com>,
        "David S. Miller"
	<davem@davemloft.net>,
        Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
	<pabeni@redhat.com>,
        Simon Horman <horms@kernel.org>, Jonathan Corbet
	<corbet@lwn.net>,
        Shuah Khan <skhan@linuxfoundation.org>,
        Stefan Hajnoczi
	<stefanha@redhat.com>,
        "Michael S. Tsirkin" <mst@redhat.com>,
        Jason Wang
	<jasowangio@gmail.com>,
        Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
        =?utf-8?q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>,
        Shuah Khan
	<shuah@kernel.org>, Randy Dunlap <rdunlap@infradead.org>,
        Donald Hunter
	<donald.hunter@gmail.com>,
        Eric Dumazet <edumazet@kernel.org>,
        George Zhang
	<georgezhang@vmware.com>, Andy King <acking@vmware.com>,
        Dmitry Torokhov
	<dtor@vmware.com>,
        Willem de Bruijn <willemb@google.com>,
        Eric Dumazet
	<edumazet@kernel.org>
CC: <virtualization@lists.linux.dev>, <netdev@vger.kernel.org>,
        <linux-kernel@vger.kernel.org>, <linux-doc@vger.kernel.org>,
        <kvm@vger.kernel.org>, <linux-kselftest@vger.kernel.org>,
        <sargun@sargun.me>, <jlinbox@meta.com>,
        Bobby Eshleman <bobbyeshleman@gmail.com>,
        Bobby Eshleman
	<bobbyeshleman@meta.com>
X-Mailer: b4 0.14.3
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAxMiBTYWx0ZWRfX52yGF+ytM1cU
 K2rNHmWBfZipVYP3WRRIOYtAQugeeQL+TwPT5LaNOFGyOgLhhn0ZorZXURL44vlfISdpUTKfcHQ
 PeRl0x8FPNukc2kwKcOc18fGUhVhJR+TmyclNtC2xL8w/I5jD+ouaPAV4Ab42TN3V8NUgWkxlrS
 YMhVNjXsLxt6GLUejor3ncLl3gELDc/z4CVyX1yYGNfC+g6TlvJ+wO4Hi2N1KYirF/HuSS0U5lw
 vHhKax5T/6VahS52R/l7ZgJtuV+K7rCZ44Jj9P3KjLZlwr4XmPi+bp2pzgc4Hi37EURA8e5GhTt
 IUmcNE1FqhGz6D29PlwCZOENtSmvKdolXOd751VryuJIPH6TDlr155dWEhP4ob8VKPu5gH7D/7P
 4GSz96aLEqI0M+nDYr9CxMunY4NNzTjBfDTJpDfLBveshx+j+WtqSAVZwNbu4JdaSsMyca3Dkby
 hNGGPpD49fPl267eVBA==
X-Authority-Analysis: v=2.4 cv=OesNnRTY c=1 sm=1 tr=0 ts=6b20b237 cx=c_pps
 a=MfjaFnPeirRr97d5FC5oHw==:117 a=MfjaFnPeirRr97d5FC5oHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=7x6HtfJdh03M6CCDgxCd:22 a=GbPsI2Ihf5RTnMjR_gZv:22 a=VabnemYjAAAA:8
 a=xFiaXek5eyy1MN0Ju3QA:9 a=QEXdDO2ut3YA:10 a=gKebqoRLp9LExxC7YDUY:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAxMiBTYWx0ZWRfX8r3/doIPWNfy
 jS4YP3Od3fGpPoZVSuJeGUzPRSM4qtGmuR5LWiXdCHBw2tvToJCa+3pnpK0GMPNZC3By/CyOvos
 XPhJESDBxswojZAQ30tRpTsJlL9+s4Q=
X-Proofpoint-GUID: WBLWAAuOkj02MP80UvHiJwT_psMbr0MQ
X-Proofpoint-ORIG-GUID: WBLWAAuOkj02MP80UvHiJwT_psMbr0MQ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01

VSOCK_CMD_DEV_NETNS_SET refuses callers without CAP_NET_ADMIN in the
init user namespace.

Add two tests: one confirms that CAP_NET_ADMIN is required even by a
privileged user and the other confirms that CAP_NET_ADMIN in an
unprivileged user ns alone is insufficient.

CONFIG_USER_NS is needed to test the CAP_NET_ADMIN + unprivileged user
ns case.

Signed-off-by: Bobby Eshleman <bobbyeshleman@meta.com>
---
Changes in v9:
- Match the netlink error in the privilege tests so an unshare or setpriv
  failure cannot pass, and reset the device if an assign succeeds
  (Sashiko)

Changes in v6:
- Require setpriv only for the two privilege tests, not every ns_guest_
  test (Sashiko)

Changes in v4:
- Require EPERM in the privilege tests, cli.py does print the errno, and
  probe unshare -Urn so a setup failure skips (Sashiko)

Changes in v3:
- Require setpriv only for the ns_guest_ tests, not the whole script

Changes in v2:
- Assert only that the command fails, not EPERM: ynl's cli.py does not
  report the errno (Sashiko)
- Use ynl cli.py for the assign
---
 tools/testing/selftests/vsock/config    |  1 +
 tools/testing/selftests/vsock/vmtest.sh | 60 ++++++++++++++++++++++++++++++++-
 2 files changed, 60 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/vsock/config b/tools/testing/selftests/vsock/config
index 5f0a4f17dfc9..4b31085558fa 100644
--- a/tools/testing/selftests/vsock/config
+++ b/tools/testing/selftests/vsock/config
@@ -109,3 +109,4 @@ CONFIG_FS_DAX=y
 CONFIG_MEMORY_HOTPLUG=y
 CONFIG_MEMORY_HOTREMOVE=y
 CONFIG_ZONE_DEVICE=y
+CONFIG_USER_NS=y
diff --git a/tools/testing/selftests/vsock/vmtest.sh b/tools/testing/selftests/vsock/vmtest.sh
index bc5c84187648..29884932b26d 100755
--- a/tools/testing/selftests/vsock/vmtest.sh
+++ b/tools/testing/selftests/vsock/vmtest.sh
@@ -94,6 +94,8 @@ readonly TEST_NAMES=(
 	ns_guest_assign_g2h_netns_host_connect_ok
 	ns_guest_assign_g2h_netns_pins_ns_ok
 	ns_guest_assign_g2h_netns_old_conn_send_fails
+	ns_guest_assign_g2h_netns_no_cap_net_admin_fails
+	ns_guest_assign_g2h_netns_unpriv_user_ns_fails
 )
 readonly TEST_DESCS=(
 	# vm_server_host_client
@@ -191,6 +193,12 @@ readonly TEST_DESCS=(
 
 	# ns_guest_assign_g2h_netns_old_conn_send_fails
 	"Check connections made before the assign stop sending once they lose the device."
+
+	# ns_guest_assign_g2h_netns_no_cap_net_admin_fails
+	"Check assigning the guest's vsock device to a namespace needs CAP_NET_ADMIN."
+
+	# ns_guest_assign_g2h_netns_unpriv_user_ns_fails
+	"Check an unprivileged user cannot claim the guest's vsock device via a user ns."
 )
 
 readonly USE_SHARED_VM=(
@@ -204,6 +212,8 @@ readonly USE_SHARED_VM=(
 	ns_guest_assign_g2h_netns_host_connect_ok
 	ns_guest_assign_g2h_netns_pins_ns_ok
 	ns_guest_assign_g2h_netns_old_conn_send_fails
+	ns_guest_assign_g2h_netns_no_cap_net_admin_fails
+	ns_guest_assign_g2h_netns_unpriv_user_ns_fails
 )
 readonly NS_MODES=("local" "global")
 
@@ -367,13 +377,22 @@ check_deps() {
 
 check_ns_guest_deps() {
 	local tname=$1
+	local deps="unshare python3"
 	local dep
 
 	if [[ ! "${tname}" =~ ^ns_guest_ ]]; then
 		return 0
 	fi
 
-	for dep in unshare python3; do
+	# test-specific guest dep checks
+	case "${tname}" in
+	ns_guest_assign_g2h_netns_no_cap_net_admin_fails | \
+	ns_guest_assign_g2h_netns_unpriv_user_ns_fails)
+		deps="${deps} setpriv"
+		;;
+	esac
+
+	for dep in ${deps}; do
 		if [[ ! -x $(command -v "${dep}") ]]; then
 			log_host "no ${dep} for test ${tname}"
 			return 1
@@ -1951,6 +1970,45 @@ test_ns_guest_assign_g2h_netns_pins_ns_ok() {
 	return "${KSFT_PASS}"
 }
 
+check_assign_g2h_eperm() {
+	local wrapper=$1
+	local out
+
+	if out=$(vm_ssh "init_ns" -- "${wrapper}" python3 /root/ynl/cli.py \
+		--no-schema --spec /root/ynl/vsock.yaml \
+		--do dev-netns-set 2>&1); then
+		log_host "assign unexpectedly succeeded under '${wrapper}'"
+		vm_reset_g2h
+		return "${KSFT_FAIL}"
+	fi
+
+	if [[ "${out}" != *"Netlink error: Operation not permitted"* ]]; then
+		log_host "no EPERM under '${wrapper}': [${out}]"
+		return "${KSFT_FAIL}"
+	fi
+
+	return "${KSFT_PASS}"
+}
+
+test_ns_guest_assign_g2h_netns_no_cap_net_admin_fails() {
+	check_assign_g2h_eperm "unshare -n setpriv --bounding-set=-net_admin"
+}
+
+test_ns_guest_assign_g2h_netns_unpriv_user_ns_fails() {
+	local unpriv_uid=65534
+	local unpriv
+
+	unpriv="setpriv --reuid=${unpriv_uid} --regid=${unpriv_uid}"
+	unpriv="${unpriv} --clear-groups"
+
+	if ! vm_ssh "init_ns" -- "${unpriv} unshare -Urn true"; then
+		log_host "unprivileged user namespaces unavailable, skipping"
+		return "${KSFT_SKIP}"
+	fi
+
+	check_assign_g2h_eperm "${unpriv} unshare -Urn"
+}
+
 shared_vm_test() {
 	local tname
 

-- 
2.53.1-Meta

