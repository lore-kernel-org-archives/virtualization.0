Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.153.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797615791;
	b=meRLK+iiHyqYDqgDEHkXwCO2zBZr++0isAibYIfQJx6Cm48+pepum8HBYfVUZ/3RRU9K
	 Z1K6to4jUhRCJq3h/Ks4fvLga0qShdPE/Sa9ZXyrd74vu4vdMrAi18nNT45A5YNxAVxE5
	 00WPOrbnHpvfbxzPVOBgr1+8M+DiI/6DZfkaBdnU5f7p2qKqczaWSsGQgGuI7fU1S7hMt
	 QUtDc1ih+z5NGEzSmWoFpd911W83P/7PlAcsYYeCZMcUuhwK07MM+uGWNZQptBfUrnrJw
	 1+SgRy42/3TRpzx2SKf7lNIDu5jEr+Rox1RA8J21s/nUoewvXslUcLQ3V+6nwmesNVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797615791;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Date:From:To:
	 CC:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Originating-IP:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version;
	bh=lB21o50OJLBoyA8NTluvWyYqpIgDU5gtm9T9kJsbF7Y=;
	b=r1tc5oLFFWRys6BIj3RNNXj0mSQM8ex+ikij58UH5HwrMDnH3ipUjDcFtgp5nKyIuDmo
	 ZShTf+BvdXdEEECOhFU4xG3XqzVUFJDZjksjVQG/1ucBUKpjqa2AOyzHXOVCTggX3Lu83
	 3oTe9IY21mmdpW7o9FVezIE5f0Bnz2uModAQZKWC0HDLJktmtUJPxuN8Uoi1qaGngTsrv
	 qujJ+0rh7UGcYSJZ212btY0I6a3onIMPZaGMAigAp+Dh10+qZ8U3Z/qSlvp+GVGqN6Hck
	 3XoSubtPFn58YTBFg5vLES01YYyYBTVf6VVSlb1A6m8pOFWMG81Huk5D8s+Eyi4KwfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=mqy0DX1j;
	arc=none smtp.remote-ip=67.231.153.30
Received: from mx0b-00082601.pphosted.com (mx0b-00082601.pphosted.com [67.231.153.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29A15606A32D
	for <virtualization@lists.linux.dev>; Fri, 18 Dec 2026 17:43:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29A15606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=mqy0DX1j
Received: from pps.filterd (m0528004.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIFs0t43644135;
	Fri, 18 Dec 2026 09:43:02 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pps82601-s2048-2026-q3; bh=lB21o50OJLB
	oyA8NTluvWyYqpIgDU5gtm9T9kJsbF7Y=; b=mqy0DX1jnE3PIAhxPouO/HBN/lE
	J3r5YrbDoB1N5gtfNnCujwCwDOdv2YjwnnYCVy/qBYvk1VAM2yYCMOkhbKF2jy/C
	RH03lB8kelKS50dbNboufdWaLzLXsInyBK3EgvMpFnQMFLVT70BIzaxa8yOzXSgu
	iDcmEQIYHRO7/outokv5fDRmDfUYUKnDrWMDfFmE4jmGkZ5CQ1BOGBQBIpImAKHw
	B4EjleNEt2noGSOoRYd+ruIiTTYzswZw8HiDzTXlRf+JGqNBLQGtkWbSBjrO4HVn
	Oi/PRT03p3gCO8sdtrIS00a+/YvUGnL3i5vJVcGo6CtNzhGoDw/VyQObHGQ==
Received: from mail.thefacebook.com ([163.114.134.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jm6vmkj8p-2
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT);
	Fri, 18 Dec 2026 09:43:02 -0800 (PST)
Received: from localhost (2620:10d:c08b:7f::4fac) by mail.thefacebook.com
 (2620:10d:c08b:78::c78f) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.2.2562.58; Fri, 18 Dec
 2026 17:43:01 +0000
Date: Fri, 18 Dec 2026 09:43:00 -0800
From: Bobby Eshleman <bobbyeshleman@meta.com>
To: <zhaoguohan@kylinos.cn>
CC: <sgarzare@redhat.com>, Arseniy Krasnov <avkrasnov@salutedevices.com>,
        <virtualization@lists.linux.dev>, <netdev@vger.kernel.org>
Subject: Re: [PATCH net 3/3] vsock/test: close accepted socket in
 vsock_io_uring_server()
Message-ID: <ayVwpD9EpqWiJYwt@devvm29614.prn0.facebook.com>
References: <20261214061241.84361-1-zhaoguohan@kylinos.cn>
 <20261214061241.84361-4-zhaoguohan@kylinos.cn>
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
In-Reply-To: <20261214061241.84361-4-zhaoguohan@kylinos.cn>
X-Proofpoint-ORIG-GUID: YeZUXIqQ5SCbJo0O8qEWy2h9y748bvKg
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA3MCBTYWx0ZWRfX8vgqwzAkKsza
 Uu07FEWu6EGrD096ZJnigooX1ZEIYvPbUq/8jXUv+P8i9avhLSZqK0F8EvGC0YCvB4meaRcSu+s
 hO1d7w7KHupDiI2yH65ETfYGoyMg/2s=
X-Proofpoint-GUID: YeZUXIqQ5SCbJo0O8qEWy2h9y748bvKg
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA3MCBTYWx0ZWRfXzr5pXcjdsao9
 PbGqPqJSztw1O6oSr7+VJMcfLrmQw9wvAAtvBIRgQXna2Tyh8M9QuJrHUzKMCYdHE24HvUBeOae
 SO4gxeT0a5N4z4mrgHSg8wxunJatM+/hT3b5JO9SctcTtG62yXSTPktql/qB2XaXSkqGdKfbUn3
 0oaqdkVI3cp49feU2Sz3x9rjwSWEQRS6g4nKEi3O7BOZe+auSeUc7mltNqgbFetsgpqBZdGCWSY
 ljXI8x1nxp2Swcc6P9kLKQewEDS3lxFknnjkZk2oWU5tB/+ZC9vjJol9H/qpIPdSEhe28uwMELb
 R51xLgH+PqosvLGVOsrla1KKn3o3ry3NWbZNiX6yx2f7CpXkqi5c9rteBVAGfxPhtg+fVA0K+YK
 n3t7AeNflNXAXiPE1OKf8OiFnyrcFyp/9cR2O/FTs9s4wm226P9QhcnBbgakEQhHcJ1YrJgyLyf
 XFKVWx70NpI7BL0er6Q==
X-Authority-Analysis: v=2.4 cv=YcEodARf c=1 sm=1 tr=0 ts=6b2570a6 cx=c_pps
 a=CB4LiSf2rd0gKozIdrpkBw==:117 a=CB4LiSf2rd0gKozIdrpkBw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=7x6HtfJdh03M6CCDgxCd:22 a=GbPsI2Ihf5RTnMjR_gZv:22 a=VabnemYjAAAA:8
 a=lS6LFhODC7KpHVhGlgUA:9 a=CjuIK1q_8ugA:10 a=gKebqoRLp9LExxC7YDUY:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_04,2026-12-18_01,2025-10-01_01

On Mon, Dec 14, 2026 at 02:12:30PM +0800, zhaoguohan@kylinos.cn wrote:
> From: Khan Zhao <zhaoguohan@kylinos.cn>
> 
> vsock_io_uring_server() never closes the socket it accepts, so each
> call leaks one fd. The function runs once per entry in test_data_array.
> 
> Fixes: 8d211285c6d4 ("test/vsock: io_uring rx/tx tests")
> Signed-off-by: Khan Zhao <zhaoguohan@kylinos.cn>
> ---
>  tools/testing/vsock/vsock_uring_test.c | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/tools/testing/vsock/vsock_uring_test.c b/tools/testing/vsock/vsock_uring_test.c
> index f2005bcc9a40a..7386857e09108 100644
> --- a/tools/testing/vsock/vsock_uring_test.c
> +++ b/tools/testing/vsock/vsock_uring_test.c
> @@ -192,6 +192,7 @@ static void vsock_io_uring_server(const struct test_opts *opts,
>  	control_expectln("DONE");
>  	io_uring_queue_exit(&ring);
>  	free(data);
> +	close(fd);
>  }
>  
>  void test_stream_uring_server(const struct test_opts *opts)
> -- 
> 2.43.0
> 

Reviewed-by: Bobby Eshleman <bobbyeshleman@meta.com>
