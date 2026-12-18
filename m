Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.153.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797615763;
	b=EYhBqVfwE+zGPZPTTnjeRofRxhvIAak9ljS3Gf8W68eVwazY0ibrG+XUU0yO7HytUEDh
	 q2R73KCSewIGZFrpvoKVCbtTFdwMrt/lVPsBZPT22M0+oIRM6Ugbi4nQoDzPN1YRiGcNh
	 YAD5uF3nktkBzTbrdqAIf5CB/rAHDX4h4EmCoLqYgBAfKFVWIuN3y0MMbwEPWZxgZ39o5
	 g6MDAZGrVMGX9qEoqkdeNPl+hBEPIjw+ucDC7aRYiZERfcGaKQhzyFEUNuOwBAgNPrU8u
	 H2t26kFyt5o7U/lyP5jPmJVGR4RSk5GGKTIfLwdWtSu7WTATh1OhViZQ6XU6HAmz7bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797615763;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Date:From:To:
	 CC:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Originating-IP:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version;
	bh=zBj0/z+pCVAm5fSeoCM++7X8Dge3HYtK5SS0fXLM9Lo=;
	b=0FZZzaA9mYrc/Aj55fVJeHNmRnsmstj76uRyO1N/nfH/VmAbghydd24GgkxFmUq5leBg
	 LU3lmSy5o2FB6tKRI+at93vklTgmoAN1B5aGix6rnYJoDwcBlp0PXBYPMigEQjZxOtOJU
	 G8qg3fHKG1wJk36Y3Rxvhz6qYlPLSQzQm9K+6gfPjQmA5tXw+P2oJJlRX0ALdt4G6u85d
	 WeUAYaVqfy1Q3wYjeVgrk2PTZmAxlJ0kujiMWeoOLE0vB3okU5ydGjMM5ascDefaW3lo+
	 TnlAYMsHzfmQl5+wxBCfXI0nyPS5cc5UEYn4XycRD1WUS/BHP7pGHo0Tt8fZh9ghh+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=XmtuKE+c;
	arc=none smtp.remote-ip=67.231.153.30
Received: from mx0b-00082601.pphosted.com (mx0b-00082601.pphosted.com [67.231.153.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D9B0606A32D
	for <virtualization@lists.linux.dev>; Fri, 18 Dec 2026 17:42:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D9B0606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=XmtuKE+c
Received: from pps.filterd (m0109331.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIFsAdT3571512;
	Fri, 18 Dec 2026 09:42:32 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pps82601-s2048-2026-q3; bh=zBj0/z+pCVA
	m5fSeoCM++7X8Dge3HYtK5SS0fXLM9Lo=; b=XmtuKE+cWfthvAg3lLzwU1OBUmH
	vsHBWkFagnaYTaWWcr6Mi2d4lKel7f47dYvBNAfIsLpcPP/DyyuKzopyrVmJUNqn
	9I7TpvHAWcVyqjSF48RFRvKNT1h+4UIfSx36GU0wtsOEfQXZBLYbA+S1lwwuWkRw
	+8+hVAB8Fk5RelnUQXgGJsUQYtbUh4bHBw7NTrTcnyKOFf7/HYsy7JfXC2Q/fz3S
	xbQbgebd8tiusxyrkuDkK2ydYIBRGcS+Zpe7VD/A+ZaJBIKaT+Rx/pkxkgZFsgNw
	w/746hKlALQvbH6DwAKYwGTKQo/JKvoqKF+pKIePFb28i1dVt2GxAVemRjw==
Received: from maileast.thefacebook.com ([163.114.135.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jme1t9sg5-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT);
	Fri, 18 Dec 2026 09:42:32 -0800 (PST)
Received: from localhost (2620:10d:c0a9:76::7fd) by mail.thefacebook.com
 (2620:10d:c0a9:6f::8fd4) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.2.2562.58; Fri, 18 Dec
 2026 17:42:31 +0000
Date: Fri, 18 Dec 2026 09:42:31 -0800
From: Bobby Eshleman <bobbyeshleman@meta.com>
To: <zhaoguohan@kylinos.cn>
CC: <sgarzare@redhat.com>, Arseniy Krasnov <avkrasnov@salutedevices.com>,
        <virtualization@lists.linux.dev>, <netdev@vger.kernel.org>
Subject: Re: [PATCH net 2/3] vsock/test: handle readv errors and EOF
Message-ID: <ayVwh7X+/uPTpBA7@devvm29614.prn0.facebook.com>
References: <20261214061241.84361-1-zhaoguohan@kylinos.cn>
 <20261214061241.84361-3-zhaoguohan@kylinos.cn>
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
In-Reply-To: <20261214061241.84361-3-zhaoguohan@kylinos.cn>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA3MCBTYWx0ZWRfXz13EcEMbBWz6
 8X6OneKhH7mWEGGArfTFr2CEX/d2aAAS0lkqrsJXULxKORqiycXH4Ywrj7ao17FPQwttSWRcdaK
 qm3Ypzry1c2VM2K4gPTOKowJ8SWJQ955EpSSAflO3opW4VQ+nqqaK4hpbNcmdJ3SyZ8amAaKbZ1
 sO/jx6up46PgPxJ8/NFOLmrz7Bq0SlHwBEd/uFTN51BGmxgTX0m8/CnuLjjU0ZdQWYA/z8Lm7ve
 jsgCkoMoadi7l6guaqaoaO+f9pbdXhxOaEDpOsC0GRHJeMB1sSajs60FGsAYhzCVe6KFTGyW4Zz
 fd4p/DWM6SIO7lqT2LoJ3px0rp767Lz3RuJXZz7lX8eZSRgWxpwRBMLSxcD8XCq+oXA2ROMmFxb
 0Y4CpijtH2QFuOLmjPrZlwMy3s+6cpX507djjc6bjMELnPQarfW4BHu4iwe5XcOiR1VdgrrM0NP
 JDciFVwfOyAoXBEOW9Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA3MCBTYWx0ZWRfX1idh5kSAmUpP
 slojySmt5YKE/pGQaKRJuWINU4K2t/18vCaf3uz8ec1EUb/iRMGVaAcRJnLDzq+/aTSEdeGtVcW
 RoYp1pTgNaS0XQU6ed/UYcZxTHoQ1ro=
X-Authority-Analysis: v=2.4 cv=X5bHu2Te c=1 sm=1 tr=0 ts=6b257088 cx=c_pps
 a=MfjaFnPeirRr97d5FC5oHw==:117 a=MfjaFnPeirRr97d5FC5oHw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=7x6HtfJdh03M6CCDgxCd:22 a=wpfVPzegXHpEFt3DAXn9:22 a=VabnemYjAAAA:8
 a=0I5y5J-fFLgWXawX_igA:9 a=CjuIK1q_8ugA:10 a=gKebqoRLp9LExxC7YDUY:22
X-Proofpoint-GUID: qj3ylQs7ZBBN4KLB_D6FEJponnqpM1SL
X-Proofpoint-ORIG-GUID: qj3ylQs7ZBBN4KLB_D6FEJponnqpM1SL
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_04,2026-12-18_01,2025-10-01_01

On Mon, Dec 14, 2026 at 02:12:29PM +0800, zhaoguohan@kylinos.cn wrote:
> From: Khan Zhao <zhaoguohan@kylinos.cn>
> 
> The receive loop adds cqe->res to the size_t recv_len without checking
> it. A negative result corrupts recv_len. A result of 0 means the peer
> closed early, and the loop then spins forever because recv_len never
> reaches data_len.
> 
> Fixes: 8d211285c6d4 ("test/vsock: io_uring rx/tx tests")
> Signed-off-by: Khan Zhao <zhaoguohan@kylinos.cn>
> ---
>  tools/testing/vsock/vsock_uring_test.c | 10 +++++++++-
>  1 file changed, 9 insertions(+), 1 deletion(-)
> 
> diff --git a/tools/testing/vsock/vsock_uring_test.c b/tools/testing/vsock/vsock_uring_test.c
> index 45e55c2916869..f2005bcc9a40a 100644
> --- a/tools/testing/vsock/vsock_uring_test.c
> +++ b/tools/testing/vsock/vsock_uring_test.c
> @@ -150,6 +150,7 @@ static void vsock_io_uring_server(const struct test_opts *opts,
>  		struct io_uring_sqe *sqe;
>  		struct io_uring_cqe *cqe;
>  		struct iovec iovec;
> +		int res;
>  
>  		sqe = io_uring_get_sqe(&ring);
>  		iovec.iov_base = data + recv_len;
> @@ -163,8 +164,15 @@ static void vsock_io_uring_server(const struct test_opts *opts,
>  		if (io_uring_wait_cqe(&ring, &cqe))
>  			error(1, errno, "io_uring_wait_cqe");
>  
> -		recv_len += cqe->res;
> +		res = cqe->res;
>  		io_uring_cqe_seen(&ring, cqe);
> +
> +		if (res < 0)
> +			error(1, -res, "io_uring readv");
> +		if (res == 0)
> +			break;
> +
> +		recv_len += res;
>  	}
>  
>  	if (recv_len != data_len) {
> -- 
> 2.43.0
> 

Reviewed-by: Bobby Eshleman <bobbyeshleman@meta.com>
