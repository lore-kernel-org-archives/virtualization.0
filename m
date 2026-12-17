Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.145.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797546755;
	b=Vs/eZhtwIClVP5Z/HTDSlg4AA5cwVXpjC+GnpSSo2xGL8qthbfQiC2NWYwRdmRbat2q+
	 HGmY2rvi+qFjwLNQueZ0F0SeAJcmggeev6vNFgi+ndzMd7s+Vc/h2Ws45pXYFEowGzmcn
	 6BxWt8L++bqkRFXuBiaegR1NZw+SqMQ1bYUWRjiO4gkMImCHg0FmhjojlIhYB/RiD+u6N
	 AdtM+AtrHVzQPnSL25zKccXKrcoIaMTjUsL3eKnQw/vLs1yst/GFr1tqiWRfI/kHWLA8Z
	 CJJZVaA/ktz7xMqMfewrRevye7GMquJQr0GB95flW5VHtwi/AIwq/L3lVKYd19gciQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797546755;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Date:From:To:
	 CC:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Originating-IP:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version;
	bh=kXcq5bulL6og4mhZhBeL3vfx+kVgd3gOlH+k8GHItOI=;
	b=g5siMVoLQJM60PRbGTtOE0ad7nZNIlqaOgc+oFwd3n5Nxs+M7pMHL9NApcUBOoCqyU+M
	 ZONZqQ1rwIA+noLz0qHNf6oUjPAUqXXyohibz2xgCBRfgX6XP/E95Lk48rajCKwbPPVVk
	 NeZya5WqBxRU4mTVqCV18yAHE+VPNcG42RwfAVjs27ysGkBn15+QKY4XOeWDwU8b1qdRp
	 GbgIW3O3u09yuILfB0cb0LSgNkxbtH8iZsytfrSbJd5VbTGR8LAyhRMCRBBb3XQbKl5Ay
	 coBy5WrqUobZFcTi7qwr1keXOUvETKeMEc1aRp/dp2trZbK56rFla681VcMgsVfO/CQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=baArimes;
	arc=none smtp.remote-ip=67.231.145.42
Received: from mx0a-00082601.pphosted.com (mx0a-00082601.pphosted.com [67.231.145.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99A99606A31D
	for <virtualization@lists.linux.dev>; Thu, 17 Dec 2026 22:32:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99A99606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=baArimes
Received: from pps.filterd (m0044010.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHMMPn4109558;
	Thu, 17 Dec 2026 14:32:30 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pps82601-s2048-2026-q3; bh=kXcq5bulL6o
	g4mhZhBeL3vfx+kVgd3gOlH+k8GHItOI=; b=baArimesdXb8IGJZWKSasY1Pjmv
	r68qGTvU/HUUaU2g8/BT3LM+aN/hSeXnBdxps2Qpxop3S9KI/nAaFOP+pst6/HU9
	3kSYQy828zoZ3jYb2oNog+973SenCgScZ9pBtK71TFCU9oBNXUu4fkISY/pSN5Sm
	zkyREt7C4TfSNXBk3hLnZVrfst+v50ZWD/vaKBJHw3m4ozBZWUXLDB4l8MFIQVgV
	KgqYty/c/J1DO3Y7r+BWX62yV9D/W8ScONhMXWjdbsXhyMtLLS1LIs0A4xIia59O
	UF2p+Npr3eYTMsxyCR4Agrrkvpdcbq5kCi3UjapKRlMWvctBy2m4PP/hPyQ==
Received: from mail.thefacebook.com ([163.114.134.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jkh83q1gn-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT);
	Thu, 17 Dec 2026 14:32:30 -0800 (PST)
Received: from localhost (2620:10d:c08b:7f::c847) by mail.thefacebook.com
 (2620:10d:c08b:78::c78f) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.2.2562.58; Thu, 17 Dec
 2026 22:32:29 +0000
Date: Thu, 17 Dec 2026 14:32:29 -0800
From: Bobby Eshleman <bobbyeshleman@meta.com>
To: Michal Luczaj <mhal@rbox.co>
CC: Stefano Garzarella <sgarzare@redhat.com>, Shuah Khan <shuah@kernel.org>,
        <virtualization@lists.linux.dev>, <netdev@vger.kernel.org>,
        <linux-kselftest@vger.kernel.org>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo
 Abeni <pabeni@redhat.com>,
        Willem de Bruijn <willemb@google.com>
Subject: Re: [PATCH net-next 0/3] selftests/vsock: support virtme-ng >= 1.41
 in vmtest.sh
Message-ID: <ayRi/fVczH3MQ2n4@devvm29614.prn0.facebook.com>
References: <20261207-vsock-vmtest-vng-v1-0-8eea9c753c97@meta.com>
 <514eb697-ae40-48aa-95df-97ab292bfae2@rbox.co>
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
In-Reply-To: <514eb697-ae40-48aa-95df-97ab292bfae2@rbox.co>
X-Authority-Analysis: v=2.4 cv=fe04WEQF c=1 sm=1 tr=0 ts=6b2462fe cx=c_pps
 a=CB4LiSf2rd0gKozIdrpkBw==:117 a=CB4LiSf2rd0gKozIdrpkBw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=7x6HtfJdh03M6CCDgxCd:22 a=8elwO82fXORLTBIkMd32:22 a=VabnemYjAAAA:8
 a=m8j3ItAjtsq9JDymNfoA:9 a=CjuIK1q_8ugA:10 a=gKebqoRLp9LExxC7YDUY:22
X-Proofpoint-ORIG-GUID: HkKlRJgHcYbHgz5wkHasfjDCfcXQz76n
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA4OCBTYWx0ZWRfX2K7TOZaw3Ztd
 Go5Btm+yIJBvehlcv0FY9cRKGPqwHMy1QSmr7wTHl8WzXZtWtWt3T0EDfiRAjpEJjgFqxmhRd1s
 LdhCNSfBwe9OkvrxGPZuLdp+Ye0eiBwAfpM/xXqdt02YgGURxPBAIikAoXywrSRGm2ScVP8ymEA
 RdDkKzN99yc1M3gOcRO1bv6iHOoiyhALa4ZDokDO+LlX04ZCt/UbFSvtmDV/++DPRusKtjFAXHT
 rvy/sjACmhsMd1lvVJ6xUNGeijx9hhhH4W+wUvfnI7lxvilXIhUKFexaErnsrIrbaq1avEzI2hB
 jMtM6siig6c8nYCj6NXzDf3WEQywTfYQx9Sr3Sw39rc+fGJlFpMKFb+iCjuiuF0zx7FITSN0XdS
 bJ0s5lyb7y6HQTlCsDIpepZ1g1WbrqmKp9vN7+lXXDVCEVZwq6IAuTd4GIB2CLE3IOioFYLXeML
 LiPc4bjlmV/uW0c0f7w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA4OCBTYWx0ZWRfX4VAeFP1jFkQN
 sfZs3n2n4hMbiLen9s+7gGNem/bLLDXCGP2GClVsqGABD8lhv1H8Esh+hwf9ZuWt1TjdP2vuuOw
 XbhRU7K8flyAx1oSWTG4B4iVJcYtWoo=
X-Proofpoint-GUID: HkKlRJgHcYbHgz5wkHasfjDCfcXQz76n
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_06,2026-12-14_01,2025-10-01_01

On Tue, Dec 15, 2026 at 05:00:06PM +0100, Michal Luczaj wrote:
> On 12/8/26 02:19, Bobby Eshleman wrote:
> > vmtest.sh doesn't work with virtme-ng 1.41 and later. It sets up guest
> > ssh by hand using virtme-ng's private kernel cmdline variables, which
> > 1.41 changed, so no sshd starts in the guest and every test that needs
> > a VM times out waiting for ssh.
> > 
> > This series makes vmtest.sh work with 1.41 and later by switching to
> > virtme-ng's own ssh support. virtme-ng sets up the guest ssh server
> > ("--ssh --ssh-tcp") and vm_ssh() connects with "vng --ssh-client", so
> > vmtest.sh no longer depends on virtme-init internals. The vsock_test
> > control port gets a slirp network of its own. Older virtme-ng versions
> > keep the existing path.
> > 
> > Signed-off-by: Bobby Eshleman <bobbyeshleman@meta.com>
> 
> Works great under 1.42.
> 
> Tested-by: Michal Luczaj <mhal@rbox.co>
> 

Thanks for testing it!

-Bobby
