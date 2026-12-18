Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.153.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797615714;
	b=i75a/Ief9PlEBolra/BLUJg0KeQRDVmFoZgWuOD3NbtexqxgVTvbxTTU21bKvv6EHTRA
	 KKRZ91guMB+dD9hGXjYSUHLCt1USrYiowjNG+B5m6P62dDxnW+X67Nu9OSvoaUPk6BZ6b
	 6tuiTusywgg/a5WQniDV1S8keX4057xgzDI6fkk4Lnizi6YzX1ohvSJDIFLrUWWV2tVZZ
	 it10habsC4UNiQ34tNYgRAJNzdx8orGfpZ327Nr04KcfBoT8POCHLEMtbSud2mjiKpI4S
	 YzaTRtUxHKjwiq586R/nnfbtrpKIDoQ6/5Llc1KtuuggOE0Ey9f++fzUOMDk3zhW4Zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797615714;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Date:From:To:
	 CC:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Originating-IP:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version;
	bh=Y+0rDriqR6+NR51xH4NIE5wtng7EDXCDZ/Ue2ce6Ygg=;
	b=JwSgHiQ4JG2XIT+V+3fQYKXPeD+pdrdD+lM7aI3KQl4G22yY/ludSnYboy3ieu9CEY4O
	 6PJPkGOp7paa8UzEQjL2Zm92RPs7sfWFzTklKR0dXBE9FGS6gHQYvl/ayheeeQghl1pxm
	 m685vQ7DthqZEk3Q5RpIc1su60q1rxmy23D4LoODt9aX2Bw4/bFvAQg5vhSP+O0aGkFit
	 6bbib5cl78bgL6w3Z9KtYGzOntOpkqzHgWfb+guiU6kSEB88q6LRyKiipgU0dKlaYvlRi
	 JIfypwCLtPlsJwhnymhy146sNZu07MpxlIEKdWuOB7FR3TxS4QchhNrUv/gi021aPnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=NVxhbqrN;
	arc=none smtp.remote-ip=67.231.153.30
Received: from mx0a-00082601.pphosted.com (mx0b-00082601.pphosted.com [67.231.153.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F6B8606A32D
	for <virtualization@lists.linux.dev>; Fri, 18 Dec 2026 17:41:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F6B8606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=NVxhbqrN
Received: from pps.filterd (m0089730.ppops.net [127.0.0.1])
	by m0089730.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6BIFrvMJ2754408;
	Fri, 18 Dec 2026 09:41:44 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pps82601-s2048-2026-q3; bh=Y+0rDriqR6+
	NR51xH4NIE5wtng7EDXCDZ/Ue2ce6Ygg=; b=NVxhbqrNlgNjOggWkNJR/BEawn9
	SgIbSoMO6GfoNEXNceeyaSlmyqw9QA/XpltELM/Ta1fDfFwj3SS83YvtXIDHeYzm
	gYm0GBge/Z1BheXffPRORe+Qyypczr4RXLM/bi07ZgA8Wsfjg0QvHpvMvrf+yret
	GrPFAy+OQCm8qPgw/EIYL3Hq8zeTZx+2p2VpfpCFOpxLmvK4AMMVPCR8AEEimE0e
	DGJVm6lQGom19BBXHz16/0nWcXWJxYdnAqOM2Fl+AoREYmQS2klcFvG7xGU1fUPD
	vDUntiatOswgqn5vxMe9u21bTYiBMfIvRLPSIq7GM0G2kqs+rxAygzEagtA==
Received: from mail.thefacebook.com ([163.114.134.16])
	by m0089730.ppops.net (PPS) with ESMTPS id 4jmshemm44-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT);
	Fri, 18 Dec 2026 09:41:44 -0800 (PST)
Received: from localhost (2620:10d:c08b:7f::487c) by mail.thefacebook.com
 (2620:10d:c08b:78::c78f) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.2.2562.58; Fri, 18 Dec
 2026 17:41:43 +0000
Date: Fri, 18 Dec 2026 09:41:42 -0800
From: Bobby Eshleman <bobbyeshleman@meta.com>
To: <zhaoguohan@kylinos.cn>
CC: <sgarzare@redhat.com>, Arseniy Krasnov <avkrasnov@salutedevices.com>,
        <virtualization@lists.linux.dev>, <netdev@vger.kernel.org>
Subject: Re: [PATCH net 1/3] vsock/test: fix buffer overflow
Message-ID: <ayVwVraZVQmuD8zF@devvm29614.prn0.facebook.com>
References: <20261214061241.84361-1-zhaoguohan@kylinos.cn>
 <20261214061241.84361-2-zhaoguohan@kylinos.cn>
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
In-Reply-To: <20261214061241.84361-2-zhaoguohan@kylinos.cn>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA3MCBTYWx0ZWRfX/O1LEz7xyQdK
 l9R92rvXKCd6e90bt1z+nMeA31E5oWXaV6Q3KA1f6raBbbUAcCkAob5jbsRbZyfL2hEgrsvFQKk
 c5bOJEQf6qsyY/oIQIUXCDfXfA6tOwU=
X-Proofpoint-GUID: VLbJ55bezfxNsHrpYATZa_4PPuCUd6Ok
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA3MCBTYWx0ZWRfX7IA4eEjuc6DK
 3ENkaAxFzXNQR9tRK4Pf1J8SCL9SZP/c1M2d9ivFx8WbQWkD7aQmyPps18qQr1eXQvxgpbUuQum
 Rfiq2N5p6nuAMi3X0PhvPKHNQZi/nUi9I8usF7AvJ8+3LcqVxLFU4cXqyBT8LeTcWfevRoF5AU9
 hZTwRgXL+DZqnMLV5eocyjxL2Gc7JqkH/yEWP+VugrE065MF8GsMiONuL9jiJoI2DD9a7qmg3rE
 CfeuuyEgYxKl9mnlNV8wTmEgJ8E3JPtWKdOh5xxpae2k9ecpNaHyGAQjsbj4FIoRINzLMfrIhVS
 yi8+lEUU3Lise6yVR1jZg/AWphZUMTr4BCKADiTOJU1DHmk1r7SKzwKRAhaGH+++6kAtNfU/OaI
 2rMdWmsiXqCEA1YNKV0zvmAqqf0qwOvTqhBQ197gtocZDXg08hcEx98889XHffaM6TR1haBE88X
 x6yocVpw+RpJXxAINGA==
X-Proofpoint-ORIG-GUID: VLbJ55bezfxNsHrpYATZa_4PPuCUd6Ok
X-Authority-Analysis: v=2.4 cv=WaiZ+EhX c=1 sm=1 tr=0 ts=6b257058 cx=c_pps
 a=CB4LiSf2rd0gKozIdrpkBw==:117 a=CB4LiSf2rd0gKozIdrpkBw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=7x6HtfJdh03M6CCDgxCd:22 a=855S8uPTkML1Oy45N9_h:22 a=VabnemYjAAAA:8
 a=hlgRmnuWmOWYJypC238A:9 a=CjuIK1q_8ugA:10 a=gKebqoRLp9LExxC7YDUY:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_04,2026-12-18_01,2025-10-01_01

On Mon, Dec 14, 2026 at 02:12:28PM +0800, zhaoguohan@kylinos.cn wrote:
> From: Khan Zhao <zhaoguohan@kylinos.cn>
> 
> The receive loop reads into data + recv_len, but sets iov_len to
> data_len. After a short read, the next readv can write recv_len bytes
> past the end of the data buffer.
> 
> Set iov_len to data_len - recv_len.
> 
> Fixes: 8d211285c6d4 ("test/vsock: io_uring rx/tx tests")
> Signed-off-by: Khan Zhao <zhaoguohan@kylinos.cn>
> ---
>  tools/testing/vsock/vsock_uring_test.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/tools/testing/vsock/vsock_uring_test.c b/tools/testing/vsock/vsock_uring_test.c
> index c6cc51db7adcf..45e55c2916869 100644
> --- a/tools/testing/vsock/vsock_uring_test.c
> +++ b/tools/testing/vsock/vsock_uring_test.c
> @@ -153,7 +153,7 @@ static void vsock_io_uring_server(const struct test_opts *opts,
>  
>  		sqe = io_uring_get_sqe(&ring);
>  		iovec.iov_base = data + recv_len;
> -		iovec.iov_len = data_len;
> +		iovec.iov_len = data_len - recv_len;
>  
>  		io_uring_prep_readv(sqe, fd, &iovec, 1, 0);
>  
> -- 
> 2.43.0
> 

Reviewed-by: Bobby Eshleman <bobbyeshleman@meta.com>
