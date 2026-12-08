Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.145.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796692775;
	b=ohrI/5g6Kb/X4ZPiNvGOzqU75CePLQABRNN94IBvuIh61XxS96oyrz204e1aeSXErXuP
	 GuUErGn2oRZn/c6uIpMqrwMopx7CNg+SzgdcXtIrVxDRQDmOr6ZkySiKaHU3FcAt/YWj3
	 jbq43/B/mmJaBR/sFC/5Gh8lYoahF5BLFfRvo+zzqlBW9q6+45u9vfyHidvEHWAJA5fOz
	 RWyDO82fYzklZPuQ07Lr0BkVuKDX35QgRwIypWFnPESadrRIk3fbOZlyXSVh80VEMemRc
	 t6FKLJ/zU7fbiMWYLUNJDPxaVLeuGwUcsVS4mOXP8nmkpkLD11AOs4XUcsWoOo9YtfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796692775;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:From:Subject:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:CC:X-Mailer:X-Originating-IP:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version;
	bh=cjeMEqqUMFO2brKkWeFDZlDxg6HeLI03q7tfaBCsr9g=;
	b=yWkUDiWgju4WzHklR1Y4NXVaRykt8FmAHO6NGPFIx38xtljsUf1gbsf/175EEsmEzsJv
	 uay7aBnBzKegDWPU9s2gpAVGfzyDnLhp1Qj9RlI9+GpOPPUq1zoQKdoBkGv4ZrqPzIO7T
	 eNP0Wo1/T6JyGXzMg9i4/DRE0WtuifnP1of4HkAplBGMFaO0GXOdvJOrecaCM6qy3vkiK
	 H7kHzENMN79Az+yKp6G5nW59+rPgpW/EKuivOlyiaPuwDPVNwX0ssl2nRsika0EqadVqt
	 szYf1AjsCLiw5hcepbG10HNw1pY8XgKWWpbIKjWwsXWwG7q9Av+vRMs9eC5fA0gkl2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=iK9FdfyC;
	arc=none smtp.remote-ip=67.231.145.42
Received: from mx0a-00082601.pphosted.com (mx0a-00082601.pphosted.com [67.231.145.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA3D3606A338
	for <virtualization@lists.linux.dev>; Tue,  8 Dec 2026 01:19:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA3D3606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=iK9FdfyC
Received: from pps.filterd (m0528007.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7JVjPR4105353;
	Mon, 7 Dec 2026 17:19:29 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=pps82601-s2048-2026-q3; bh=cjeMEqqUM
	FO2brKkWeFDZlDxg6HeLI03q7tfaBCsr9g=; b=iK9FdfyCQFjeTVIRlIDVDvF4R
	8W2Qs3cxTNLxkWrJFju+iZ+7/gMgytOmQ5GK8RPSotjuh06ZfHWCBAlT5OJMKoEf
	Q3LMAM9zlFmtuSYSCl1rVWbDQBz7xynD+I8eL01BS4dxHpMSrLuMOk1LZVrXtKoJ
	FbAOrHNnuNSBt3kwkuSRhARDLccstKN72ytqfoaxrVbDtm8gUYC32aIlJzeaqR9Y
	kuWr5qiiZrcQkvnjAHiuR+vBetrck/trh/AbRY58Pojvcf1G18R7Qay+ZhVpypis
	ETAbWgWBiASs4iYQotsJchrfsjzOW9P2VS3PxH/wr+TNkgqfU3We6peEO+O2g==
Received: from maileast.thefacebook.com ([163.114.135.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jd7gvssxm-2
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT);
	Mon, 07 Dec 2026 17:19:29 -0800 (PST)
Received: from localhost (2620:10d:c0a8:1b::30) by mail.thefacebook.com
 (2620:10d:c0a9:6f::8fd4) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.2.2562.57; Tue, 8 Dec
 2026 01:19:27 +0000
From: Bobby Eshleman <bobbyeshleman@meta.com>
Subject: [PATCH net-next 0/3] selftests/vsock: support virtme-ng >= 1.41 in
 vmtest.sh
Date: Mon, 7 Dec 2026 17:19:12 -0800
Message-ID: <20261207-vsock-vmtest-vng-v1-0-8eea9c753c97@meta.com>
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
X-B4-Tracking: v=1; b=H4sIABBbF2sC/x3MQQqDMBAF0KsMf+1AYrHSXKV0oXFih9KxJCEI4
 t0LvgO8A0WySkGgA1maFt0MgXxHiO/JVmFdEAi96+/e3xy3ssUPt2+VUrnZynFMaXi4aYjjjI7
 wy5J0v8onTCqb7BWv8/wD8gCzOmwAAAA=
X-Change-ID: 20261130-vsock-vmtest-vng-c7ff590a5c7b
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
X-Authority-Analysis: v=2.4 cv=Mer5KJ/f c=1 sm=1 tr=0 ts=6b175b21 cx=c_pps
 a=MfjaFnPeirRr97d5FC5oHw==:117 a=MfjaFnPeirRr97d5FC5oHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=7x6HtfJdh03M6CCDgxCd:22 a=4h92JMTCafKA-fb_NiOh:22 a=VabnemYjAAAA:8
 a=PcJpezMRAQNvnaVZzekA:9 a=QEXdDO2ut3YA:10 a=gKebqoRLp9LExxC7YDUY:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAwNCBTYWx0ZWRfX13WfvWWtzpOU
 XwfQuhR41X80lksmwDwXOq39xCb4QjjzNgmBtFA1E1ukrva0j+3x5g4LHzBen2qdynI57/+yKvn
 0AFJc04kgWUir7jYHisr/wcLzVsbK3U=
X-Proofpoint-ORIG-GUID: VR8tVAieGmnfMLyr8afQ-i4varosGkj4
X-Proofpoint-GUID: VR8tVAieGmnfMLyr8afQ-i4varosGkj4
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAwNCBTYWx0ZWRfX+j5nFE9mYKKL
 5lV/SfJQ35wh/8V67fXYGMknrpg1KTS6qnL+AWHGIr1h9MXZWR5UaY0vYbxrGi4MIuw/ibXvvXb
 SUUYNTto1FxtbyQjQ47/r6lYAYrk3WpuGRFawIt1n6vYd7yw0EgZtqRM4Ih+cdSe1uFPcWz1aMX
 PyHoTxog/RRuO+fR84oYGZcR6PFSQXnHwM7tirnEEpGLuY2qSHcuia/xydyIB1dOcMuLdfnVeMO
 C00aYRpreoUqVU0B1NuS/L3Z7FS55W2XSNtKSdS5v4cDOSPlqjmExlSpqgUiiLP7udbpd33sBtB
 ye2eewt0rF4PyfAok4I3h6u0/Qw3O4VTx1LnDCWnnJbhLZPrKyhXpJgx14BBMmT7M/V4U5m34h4
 c8nc47VjbVyYt4hjKPc9gm60uhfYx5boI/z04BMwXlDGeAPvP149F3HLcTaR2k6ZEYL9UCBKCpn
 9XzqO/iqWALLP8kGaLw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01

vmtest.sh doesn't work with virtme-ng 1.41 and later. It sets up guest
ssh by hand using virtme-ng's private kernel cmdline variables, which
1.41 changed, so no sshd starts in the guest and every test that needs
a VM times out waiting for ssh.

This series makes vmtest.sh work with 1.41 and later by switching to
virtme-ng's own ssh support. virtme-ng sets up the guest ssh server
("--ssh --ssh-tcp") and vm_ssh() connects with "vng --ssh-client", so
vmtest.sh no longer depends on virtme-init internals. The vsock_test
control port gets a slirp network of its own. Older virtme-ng versions
keep the existing path.

Signed-off-by: Bobby Eshleman <bobbyeshleman@meta.com>
---
Bobby Eshleman (3):
      selftests/vsock: add vng_version() helper
      selftests/vsock: use virtme-ng's ssh server on virtme-ng >= 1.41
      selftests/vsock: use virtme-ng's ssh client on virtme-ng >= 1.41

 tools/testing/selftests/vsock/vmtest.sh | 85 ++++++++++++++++++++++++++-------
 1 file changed, 67 insertions(+), 18 deletions(-)
---
base-commit: d61ae230f2f0abf745283676f206950e8e545bf8
change-id: 20261130-vsock-vmtest-vng-c7ff590a5c7b

Best regards,
-- 
Bobby Eshleman <bobbyeshleman@meta.com>

