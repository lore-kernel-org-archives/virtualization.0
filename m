Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.145.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796173685;
	b=jpMrD7AydaSuDV9tYdcqFHS+LqNy+QIXBSHYt1Cz0wkw/U36dUklELBpblne9GA6b493
	 Qizz77752jzzXV6sQCG5GvXD/TfGyqtExEfjxs/j3ot9/9R/txVq2wvaoTzbp0B1dVnuE
	 5f9eSvO0bs/0TXUNIUMGUpdASBJ7GsS/lfE71c82yLMXkyAf50ZaULJJhRy298PAjFgx2
	 t3IsVvI3G2FyVFsDa88+wzQ8x24N4PE5rSfh9lxMDq8maM7mih5oqdnVhnjd05prHDlew
	 8TrNeHzXourU3YnZHtVQBAGiRyXIkERZJZh4XpUcE0NXDYj1MK6K2ANjmsratSrgYbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796173685;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Date:From:To:
	 CC:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Originating-IP:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version;
	bh=8j34Flly6CKaf15aPk93GwITaoioLMNIJUojgnYM5Gk=;
	b=vtCdeI+tRL9MF8dYZx6e1KGf5SNN2KDocXuYSNCcBl7+t79RyO1ZaaMal6xCWEmnINSu
	 aSGoPCMd2I0JM1+VwYhp1WZ1qDzdVOb75dD6XIVBIpoYJhZ2jxYqIPjW1fE1xh7ESFVIB
	 8VK9HqenVRPqC2oQtDm03SK1D0OS3zdBiZdiZ6rx75t4i2Ky+mDdUdYaIKODI354TE69r
	 x2j05vE/WAN4jotQ2h9X8ooQd9nBjJ/tzco538TLBFTT9nl/P/ZpTytRyGMj7RiBIqF0P
	 c8grG1/Ih7IcrIRo63APd2tXWxTIvXickVzgN7MdC7GE7p5eqIRL8loNOlUfsA1BSmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=FGRDYbUL;
	arc=none smtp.remote-ip=67.231.145.42
Received: from mx0a-00082601.pphosted.com (mx0a-00082601.pphosted.com [67.231.145.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FB4F606A31A
	for <virtualization@lists.linux.dev>; Wed,  2 Dec 2026 01:08:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0FB4F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=FGRDYbUL
Received: from pps.filterd (m0109334.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1NUjaN2294448;
	Tue, 1 Dec 2026 17:08:01 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pps82601-s2048-2026-q3; bh=8j34Flly6CK
	af15aPk93GwITaoioLMNIJUojgnYM5Gk=; b=FGRDYbULcVGuMvLag1H7c+2OHkE
	k+OmrTuTeZMaiNC9P4zqFcABmp4+aiRQfGnVpk3X2nakZbBDYAW12MPaTshaPHR8
	APpaPo4rIEFo2Lmyr3W94Hcw8nKBz3JDlf2gDf/q3sy23io2vP2cnu/T403jG3VY
	xKcWcsJ3ersUKA/4NM46fONVW8EHUo/JkVsCwwyU4IkVKX9hLizCaXwwRWMalWBY
	1oR/fVRf8pUjmE0mlN5L2wCHPAmfXneGSfFlSyxWX58MbcVL8aJf/BaW1EE8bUa+
	Z3DOG6SpEvS4Y1Pfc6xvT/3Rt8PbkOcw/3UF/akfGjENMblzoiZ+fXJAM8A==
Received: from mail.thefacebook.com ([163.114.134.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4j9qxfq57c-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT);
	Tue, 01 Dec 2026 17:08:01 -0800 (PST)
Received: from localhost (2620:10d:c085:108::4) by mail.thefacebook.com
 (2620:10d:c08b:78::c78f) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.2.2562.57; Wed, 2 Dec
 2026 01:08:00 +0000
Date: Tue, 1 Dec 2026 17:08:00 -0800
From: Bobby Eshleman <bobbyeshleman@meta.com>
To: "Michael S. Tsirkin" <mst@redhat.com>
CC: Stefano Garzarella <sgarzare@redhat.com>,
        Stefan Hajnoczi
	<stefanha@redhat.com>,
        Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
	<pabeni@redhat.com>,
        Eric Dumazet <edumazet@kernel.org>,
        "David S. Miller"
	<davem@davemloft.net>,
        Willem de Bruijn <willemb@google.com>,
        Simon Horman
	<horms@kernel.org>, <virtualization@lists.linux.dev>,
        <netdev@vger.kernel.org>, <kvm@vger.kernel.org>,
        <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH net-next] MAINTAINERS: add Bobby Eshleman as vsock
 co-maintainer
Message-ID: <aw9vcA4WfPKay5Cm@devvm29614.prn0.facebook.com>
References: <20261130-maintainers-v1-1-5ad9e83d2d34@meta.com>
 <20261201073815-mutt-send-email-mst@kernel.org>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Disposition: inline
In-Reply-To: <20261201073815-mutt-send-email-mst@kernel.org>
X-Authority-Analysis: v=2.4 cv=M/HYuCws c=1 sm=1 tr=0 ts=6b0f6f71 cx=c_pps
 a=CB4LiSf2rd0gKozIdrpkBw==:117 a=CB4LiSf2rd0gKozIdrpkBw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=7x6HtfJdh03M6CCDgxCd:22 a=crHB47gyY4rKiduisYu9:22 a=VabnemYjAAAA:8
 a=20KFwNOVAAAA:8 a=6NUxBcJ-_MTqTKn_K7YA:9 a=CjuIK1q_8ugA:10
 a=gKebqoRLp9LExxC7YDUY:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAwNCBTYWx0ZWRfXyY/kYSXNXetT
 WU7CAr/aQ8603yKRVdgm05+KbMC9wa8QhC52rQftdskiAS5qjj7HTy4vSIl/Tyy93v1tL/f5YXY
 R7aKM91kBWoymdbP9GDPdpISWF47Qa8=
X-Proofpoint-GUID: Zf_BS3VB_0PBuxPDf-AwtieDGzEpGWUt
X-Proofpoint-ORIG-GUID: Zf_BS3VB_0PBuxPDf-AwtieDGzEpGWUt
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAwNCBTYWx0ZWRfX6UgVAoej1tq0
 wIVWSfyDFkoxRlRuV6Sh3kFXI4BYe4iRARy/IR/y8u0o6lsgGvoLgcQAHzpa9HQ+AGCifUXa//m
 R0ff/RxdFUvuofhbA5fxUQIA6rU7T8EzR1MaRlrSMXF/dcEzJIDqO1AFJSxo17hP1Kg6V7Ex1+w
 ESTl0sX31+Dtbles2VfLKn+C9gGEhtQCwaNIpiJSuv6iGQkdKie3vJN/ZSQmDsa2E66K9WdOaf0
 Fr35z1o+klQJt9q2isJAR7P3+Yu04UA/5aelFYmWM1hnrLHNn22z7fqvsQp9Ux5rC8OMIdHO6Rz
 ZI6bE0qnu5F3di6ZpCaoUN8dMtpsUPYkEXJTjFlFLAb2Rakpc5IvA/c2QEbu65VfwiHjK0vsF6t
 Cm7Z+oCIpBYYHm5xeEBDqCcAWE+cPsuGY+jBAuTlDsp982ma3VPaN5mehY5Vb1LTJ2KwqC7PUAy
 nXZKxF7BW885M1T54hw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_05,2026-12-01_01,2025-10-01_01

On Tue, Dec 01, 2026 at 07:38:41AM -0500, Michael S. Tsirkin wrote:
> On Mon, Nov 30, 2026 at 05:22:30PM -0800, Bobby Eshleman wrote:
> > Add myself as a co-maintainer of VM SOCKETS (AF_VSOCK) and VIRTIO AND
> > VHOST VSOCK DRIVER to further help with patch review and ongoing
> > maintenance.
> > 
> > For context, discussed offlist with Stefano and Stefan beforehand.
> > 
> > Signed-off-by: Bobby Eshleman <bobbyeshleman@meta.com>
> 
> 
> Acked-by: Michael S. Tsirkin <mst@redhat.com>
> 
> Thanks Bobby for volunteering to help with this effort!

Thanks Michael, I'm looking forward to further collab!

Best,
Bobby
