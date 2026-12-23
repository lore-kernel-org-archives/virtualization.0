Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.145.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798065943;
	b=teMthqfKXohwveXYhS09OGJ1lvIE5v5CLSIA2MWBUKPM3sgfmCXOcLTeQAmwd+0srYOC
	 0ysli98KIXoIr8KCCEpxDiOm1zio8+P3JtgzzNlJMI5fvB5Si6wdFEg4te9hMh2AuqdyR
	 siy46cDXYtKztpZ5xmNaqBeDFC3xPl3pJFfWXzQFHDA8hVvUvein2mjPDgdRH5iVACNX+
	 LSgbl6yh7REag2az0j4NXayH2qja4A3UXUyjUBdQufFTVHOMEYiAZ99hz2VEIilVM2WWe
	 ZywfjRtXpWuoK8ChzdUYextp3U72SY989y7wQvLsCM/kV+nGWKvXxecMndjagz8UrOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798065943;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Date:From:To:
	 CC:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Originating-IP:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version;
	bh=38YVsJA33jtIuGdYM12XOwfyTiKJmkEz3m0rKDnaMxQ=;
	b=pPvDC4oSJuQSJ48nE3TqaItWBuaggkzPJVFvwOgwCz16Bv37/QuwCsrFkaKnDixq3TgY
	 D/rU9rnCV/VeQsIaPgY/ULoeWo/S6dU01zUMrXdsi3Z1QddZnvuJchDcj3UCHZQtdh+8J
	 JpJ59cuHIBdlGBk4jzFq+ZPC8ALpzy9BkWngkbFQbexMUhN49UgJTCJckWnAMOHDGOlR2
	 ojlqvsORzGnvSg69PsCDE+m5zn/GRNBNhi0h/RhL5/+dDYZYUdt9N6cJHbBpWXyLYb6Cj
	 DDUCUKooIJf0HzzUpftqgChQR0BopovT/vSxeYeKXuL7kGuVfYuq4fTQa+McTc5Yo5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=TokWhAg1;
	arc=none smtp.remote-ip=67.231.145.42
Received: from mx0a-00082601.pphosted.com (mx0a-00082601.pphosted.com [67.231.145.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CF45606A31A
	for <virtualization@lists.linux.dev>; Wed, 23 Dec 2026 22:45:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CF45606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=TokWhAg1
Received: from pps.filterd (m0528008.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BNJNasj1704800;
	Wed, 23 Dec 2026 14:45:39 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pps82601-s2048-2026-q3; bh=38YVsJA33jt
	IuGdYM12XOwfyTiKJmkEz3m0rKDnaMxQ=; b=TokWhAg1bf2/gJ7mjjvvQnpSIqe
	8jJx3RpshybD/fgFf7FSww52+dLtMPw/fVNGbXMhh1Rn49d4HWQiQ6bOx8Q2cGYp
	fCkMH0wwxK2LvSTohffImIASa768tSs4NQvj0ikgHWs3sgE317T+5yUIMvxdlK1S
	8R/Ld0wATC1cXb9zQ5+e2cqBqyX+KmZPw7ldOcFsKEk3yWKByUQTFRBFaMjtQ0ES
	DLQB/SI00KYGe/FY4tPvISj6M2kzF+L68O2k7l2WEAAxlQB0yrIiczNnDCmSIIDf
	QU6BpYfDoyvZ8hcOOtDoPCZus7v8QcVeqMHMJq+N7dQEn952sLaf+MBn48A==
Received: from maileast.thefacebook.com ([163.114.135.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jqxchyjfc-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT);
	Wed, 23 Dec 2026 14:45:38 -0800 (PST)
Received: from localhost (2620:10d:c0a9:76::847a) by mail.thefacebook.com
 (2620:10d:c0a9:6f::8fd4) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.2.2562.58; Wed, 23 Dec
 2026 22:45:37 +0000
Date: Wed, 23 Dec 2026 14:45:36 -0800
From: Bobby Eshleman <bobbyeshleman@meta.com>
To: Michal Luczaj <mhal@rbox.co>
CC: Stefano Garzarella <sgarzare@redhat.com>,
        "David S. Miller"
	<davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski
	<kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>,
        Willem de Bruijn
	<willemb@google.com>,
        Simon Horman <horms@kernel.org>,
        "Michael S. Tsirkin"
	<mst@redhat.com>, Shuah Khan <shuah@kernel.org>,
        <virtualization@lists.linux.dev>, <netdev@vger.kernel.org>,
        <linux-kselftest@vger.kernel.org>
Subject: Re: [PATCH net v2 3/5] selftests/vsock: parametrize
 __test_loopback_two_netns()
Message-ID: <ayxPECv8/NoHuucB@devvm29614.prn0.facebook.com>
References: <20261217-vsock-ns-loopback-seqpack-v2-0-27b740ab40e6@rbox.co>
 <20261217-vsock-ns-loopback-seqpack-v2-3-27b740ab40e6@rbox.co>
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
In-Reply-To: <20261217-vsock-ns-loopback-seqpack-v2-3-27b740ab40e6@rbox.co>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDA4OCBTYWx0ZWRfX3MEl1haZWCag
 Fmr6RqL2VV60cTCYS+7ihyeOPfjuPiaZ7nwVzJXRuSomVs+4rAeEjhGJFOGrqqUdJVsQTfxRx1o
 p75PLYvnlmr3aHBJeq5dMn0QkBgGTOU=
X-Proofpoint-ORIG-GUID: kKioVj5NsO4_XWly42Xpvcz4RrbVlXmD
X-Authority-Analysis: v=2.4 cv=IOOXmQvG c=1 sm=1 tr=0 ts=6b2c4f12 cx=c_pps
 a=MfjaFnPeirRr97d5FC5oHw==:117 a=MfjaFnPeirRr97d5FC5oHw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=7x6HtfJdh03M6CCDgxCd:22 a=_1IyUuN4QrATX339ibzo:22 a=VabnemYjAAAA:8
 a=YcBzFf2PrrcuxUjc3EsA:9 a=CjuIK1q_8ugA:10 a=gKebqoRLp9LExxC7YDUY:22
X-Proofpoint-GUID: kKioVj5NsO4_XWly42Xpvcz4RrbVlXmD
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDA4OCBTYWx0ZWRfX84sFLv2gOtCM
 4kcUZc6OkgJbpTZndD9CfUWf821O5jTFDdhAeFs5rr0Mrj8IEpyWT0NX7v4bZVMMdBWgK6TJOup
 +MQDDj2mN/+OLVQnXFQ2alj4NaeUdWneiaXk2biefnlW+r1803slE02IzIed5f7/ZyNp5oQY4GA
 i96o/AniAsgHi5/HXn2jX0jo3ZFBIccZOkPFRSV5yOvCPNrInhM/Oj6sF6U4DqBfTUDjQl+46gF
 9yob/vbDcsiMbRB2oJkW47QYXImuu2imY12jjQQpUa1xeKLauNrxH2zK5fEPWdyjHYj4hWBgOVi
 oQQo+tdZ2cQd1Q3IoX5HhIUEwb1Xvz5/6JJ9Cg30NY+6p4TSmBVc5vI9Sgf9SfsvEZgFfv1D3ZQ
 saPgD3CMyMfPu4NdICNvUEie2DTBtZqucYHXLuw0PbrCjzd0Ks6Lq2p4nTbAlYU9BNpBD1avuX3
 vxCzo0YFKFEwM/vHI1g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_06,2026-12-23_01,2025-10-01_01

On Thu, Dec 17, 2026 at 10:33:47PM +0100, Michal Luczaj wrote:
> Let socat run with a caller-supplied socket type specifier.
> 
> Signed-off-by: Michal Luczaj <mhal@rbox.co>
> ---
>  tools/testing/selftests/vsock/vmtest.sh | 23 ++++++++++++++++++++---
>  1 file changed, 20 insertions(+), 3 deletions(-)
> 
> diff --git a/tools/testing/selftests/vsock/vmtest.sh b/tools/testing/selftests/vsock/vmtest.sh
> index 48440ca32e9e..656cba242414 100755
> --- a/tools/testing/selftests/vsock/vmtest.sh
> +++ b/tools/testing/selftests/vsock/vmtest.sh
> @@ -1118,9 +1118,10 @@ test_ns_diff_local_vm_connect_to_local_host_fails() {
>  	return "${KSFT_FAIL}"
>  }
>  
> -__test_loopback_two_netns() {
> +__test_loopback_two_netns_sotype() {
>  	local ns0=$1
>  	local ns1=$2
> +	local socktype_arg=$3
>  	local port=12345
>  	local result
>  	local pid
> @@ -1130,12 +1131,16 @@ __test_loopback_two_netns() {
>  	log_host "Launching socat in ns ${ns1}"
>  	outfile=$(mktemp)
>  
> -	ip netns exec "${ns1}" socat VSOCK-LISTEN:"${port}" STDOUT > "${outfile}" 2>/dev/null &
> +	ip netns exec "${ns1}" \
> +		socat VSOCK-LISTEN:"${port},${socktype_arg}" STDOUT \
> +		> "${outfile}" 2>/dev/null &
>  	pid=$!
>  	host_wait_for_listener "${ns1}" "${port}" "vsock"
>  
>  	log_host "Launching socat in ns ${ns0}"
> -	echo TEST | ip netns exec "${ns0}" socat STDIN VSOCK-CONNECT:1:"${port}" 2>/dev/null
> +	echo TEST | ip netns exec "${ns0}" \
> +		socat STDIN VSOCK-CONNECT:1:"${port},${socktype_arg}" \
> +		2>/dev/null

I'm surprised to learn socat will accept the trailing comma.

>  	terminate_pids "${pid}"
>  
>  	result=$(cat "${outfile}")
> @@ -1148,6 +1153,18 @@ __test_loopback_two_netns() {
>  	return 1
>  }
>  
> +__test_loopback_two_netns() {
> +	local rc0
> +
> +	# SOCK_STREAM
> +	# socat takes socktype as an integer, but its value for STREAM varies by
> +	# arch (1 on most, 2 on MIPS). Omit it: that's socat's default anyway.
> +	__test_loopback_two_netns_sotype "$@" ""
> +	rc0=$?
> +
> +	return "$rc0"
> +}
> +
>  test_ns_diff_global_to_local_loopback_local_fails() {
>  	init_namespaces
>  
> 
> -- 
> 2.56.1
> 

Thanks!

Reviewed-by: Bobby Eshleman <bobbyeshleman@meta.com>
