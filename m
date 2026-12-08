Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.153.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796692776;
	b=b/X4BwlvMhrhsztozdfaSzoiF3wP5kr4pxhv/vu31GiaLs7eCqYKIWqqWTW01NnfFDc5
	 y0voAHDkyS4YYPh6bpH6Ph+7n/LIpUsykKie3eK4hcZz/jGxqF0ijNbfN8twbetkTrtnt
	 bjDtMhB5mcdDAnohByefjDMCTGwLKy/frHJSJcfjegjDID0IWmHFVh3aPpb0VpLw4k+Pr
	 f8BvKo/AwYF4vN48ncTTQgu+9A5Jvblu1vBoElZ8ntQsPY/iiqcvzJwjEzxZozHrJPS7x
	 Ix8RCS/nswM70CetHJR5w/VBq6iUL7lQGFj4L6ZStmyBqWnRQO2dSt+2OIf74xfNURw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796692776;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-ID:References:In-Reply-To:To:CC:X-Mailer:X-Originating-IP:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version;
	bh=lvBPc7bXd8DVYV/LVACLsKwRpqR1fuVRR4Yp2X8hILw=;
	b=hWpNdUF9laVjcTEdKLjSmdOiVW+5U+zl9p8c/tWahDEu1tYLbuRVMkfXvKZJ7++3AgAF
	 pvhyY2MS3q6kt96Yy5m3sLleypG7zMm+zkTGR1S1lPxaIDrd/INoYAQRspKgNbpu+nwO6
	 q/qUir+D2bFlO8dItc11yJmZ8SVd235g7K5ycCPCp1kTAuiMfQNS6gn2f4XmejNlKpa1Q
	 WigentyeW1QbiQSGR5rI1kej1uyORTrJP7Lgg9xg8YJOhvNQuU7nOJE+gHJ5kq69VUyPa
	 sanB0mmxw3WPckMiWo0th6KrL8cw775118WGlbOjwymShA/ov/K24HGrF72cGuWrtZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=FgHShdDV;
	arc=none smtp.remote-ip=67.231.153.30
Received: from mx0b-00082601.pphosted.com (mx0b-00082601.pphosted.com [67.231.153.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E982606A32D
	for <virtualization@lists.linux.dev>; Tue,  8 Dec 2026 01:19:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E982606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=FgHShdDV
Received: from pps.filterd (m0528004.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7JVmf1892603;
	Mon, 7 Dec 2026 17:19:31 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=lvBPc7bXd8DVYV/LVACLsKwRpqR1fuVRR4Yp2
	X8hILw=; b=FgHShdDVv6y0Ysfxp6EsuKPCK7mbl0GgMgfgK3sQybZGXGRBhXFJc
	IcQEiCMTUhRe7sPe5Jt/4yZFIBAEfaLgZBM9Le6BSoIN1B/UlrhSEx4Hmx1HYBoZ
	DlJkwUUwENnnTn1Wg/TlFql+SRk5k40vzmhnhnoB3MWoHvyQiUj2bl8m1/RAkeLV
	KSFJn2UMDdOXGTKXsjn3d84sq4q2uZHnzB9BWgkuijQ3mt9asCSi+VcWveIt4m/w
	3rKpV05ayKkkkakKs3gkGciF9+PLJCi+TllIQaxIbcRnGMmXLOoqMfEaeFsxW6Ec
	RR0vwu+BfjAm9TKFZXr9Q1v3oXazGSHyg==
Received: from maileast.thefacebook.com ([163.114.135.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jd54hjnt7-2
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT);
	Mon, 07 Dec 2026 17:19:31 -0800 (PST)
Received: from localhost (2620:10d:c0a8:1b::2d) by mail.thefacebook.com
 (2620:10d:c0a9:6f::237c) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.2.2562.57; Tue, 8 Dec
 2026 01:19:30 +0000
From: Bobby Eshleman <bobbyeshleman@meta.com>
Date: Mon, 7 Dec 2026 17:19:15 -0800
Subject: [PATCH net-next 3/3] selftests/vsock: use virtme-ng's ssh client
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
Message-ID: <20261207-vsock-vmtest-vng-v1-3-8eea9c753c97@meta.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAwNCBTYWx0ZWRfX+54qhaIIijWr
 Sjbk4Z8zV/N4jfo/yLMh/McrY6pApJ7MwNvqthWbXxVIR4nM6RMG+TSfXfIjQCn7GymTeB6Iwpr
 dF0tITczlfbcwla9xMc+pQ7rChoT/ik=
X-Authority-Analysis: v=2.4 cv=b/YncdGx c=1 sm=1 tr=0 ts=6b175b23 cx=c_pps
 a=MfjaFnPeirRr97d5FC5oHw==:117 a=MfjaFnPeirRr97d5FC5oHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=7x6HtfJdh03M6CCDgxCd:22 a=GbPsI2Ihf5RTnMjR_gZv:22 a=VabnemYjAAAA:8
 a=d4jWVjSo-UBUKuMQrAoA:9 a=QEXdDO2ut3YA:10 a=gKebqoRLp9LExxC7YDUY:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAwNCBTYWx0ZWRfX0TOhu3x2sV3M
 AXtAE8iinyf+3fbDa0t5qOqyblOXNc7nr6/pvab7IJMS4IwCLnN+J8L/MVGYXU7SNL7Yqxqaui0
 Ohhjq1t96LPvv15PUb6g/zFKKyMzz/aOAvY6S/8eqe/0kDt1ZTS7EmLVD+6fL+WBH65iZS8AI0W
 GJwUpySrZcN48kpvgmTSpEsZH8DQeO7tjKHCTLRo939NeNJZGr6NXSvssS4HpfNJ7V5B+Igcp25
 4mOj9L3YFXKo9h6wKegUcED9zC+5vNyVdupuPL9OSZcJu80oKt+pckigqcGLUFRhCK2q8NEZd2c
 m1YFEpjseyVDfqP317O6AGAfaPFLVmM3/0nhQ4HOfySjphCUCS0lw8sgdZVZfZHUCFjnAfoaNkk
 eA1rX+UDxqAVk0nVLMWBW/tmoR/FnTLu6CU0VfrmW5n2GI0lEAIX55luGjDubosDTExVjfWvYCs
 RGNEJncmQtt75gBIZ1w==
X-Proofpoint-ORIG-GUID: iZ7GkzfeRoJr5eG-EOhRK8bdjC63irND
X-Proofpoint-GUID: iZ7GkzfeRoJr5eG-EOhRK8bdjC63irND
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01

vm_ssh() uses its own key, which only works because virtme-init happens
to install ${HOME}/.ssh/id_*.pub in the guest.  On virtme-ng >= 1.41,
use "vng --ssh-client" instead so vmtest.sh does not depend on that.

vng --ssh-client runs commands with --remote-cmd, which does not read
stdin, so vm_ssh() call sites that pass a script on stdin need to pass
it as an argument instead.  vm_wait_for_listener() is the only one.

Signed-off-by: Bobby Eshleman <bobbyeshleman@meta.com>
---
 tools/testing/selftests/vsock/vmtest.sh | 29 +++++++++++++++++++++++------
 1 file changed, 23 insertions(+), 6 deletions(-)

diff --git a/tools/testing/selftests/vsock/vmtest.sh b/tools/testing/selftests/vsock/vmtest.sh
index ecc120660861..e92a5a81539a 100755
--- a/tools/testing/selftests/vsock/vmtest.sh
+++ b/tools/testing/selftests/vsock/vmtest.sh
@@ -255,6 +255,22 @@ vm_ssh() {
 
 	shift
 
+	if use_vng_ssh; then
+		# ssh(1) consumes "--", but --remote-cmd would pass it to the
+		# shell, so drop it.  --cwd overrides the implied --pwd.
+		if [[ "${1}" == "--" ]]; then
+			shift
+		fi
+
+		HOME="${TEST_HOME}" ${ns_exec} vng \
+			--ssh-client "${SSH_HOST_PORT}" \
+			--ssh-tcp \
+			--cwd /root \
+			--remote-cmd "$*"
+
+		return $?
+	fi
+
 	${ns_exec} ssh -q \
 		-i "${SSH_KEY_PATH}" \
 		-o UserKnownHostsFile=/dev/null \
@@ -406,8 +422,11 @@ handle_build() {
 }
 
 setup_home() {
-	mkdir -p "$(dirname "${SSH_KEY_PATH}")"
-	ssh-keygen -t ed25519 -f "${SSH_KEY_PATH}" -N "" -q
+	if ! use_vng_ssh; then
+		mkdir -p "$(dirname "${SSH_KEY_PATH}")"
+		ssh-keygen -t ed25519 -f "${SSH_KEY_PATH}" -N "" -q
+	fi
+
 	cp "${VSOCK_TEST}" "${TEST_HOME}"/vsock_test
 }
 
@@ -601,10 +620,8 @@ vm_wait_for_listener() {
 	local port=$2
 	local protocol=$3
 
-	vm_ssh "${ns}" <<EOF
-$(declare -f wait_for_listener)
-wait_for_listener ${port} ${WAIT_PERIOD} ${WAIT_PERIOD_MAX} ${protocol}
-EOF
+	vm_ssh "${ns}" -- "$(declare -f wait_for_listener)
+wait_for_listener ${port} ${WAIT_PERIOD} ${WAIT_PERIOD_MAX} ${protocol}"
 }
 
 host_wait_for_listener() {

-- 
2.53.1-Meta

