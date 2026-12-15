Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.145.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797377032;
	b=QcskDXXJYlpifG5T0PQlQ2uMxWE3MCvW3TZcHJbkc+Kexuj9zuHA9O4E1jlrVkio7FvO
	 98ybPqI0v88GMqz4pQIU3U9Iy4ookEDQvJEplrrpGRWb3T5vxNeu02PZ6gW4IpQPGSeRh
	 HiHV8SHUsTYxr38EHYupPIIv+IBHm6wwzUjZR6ueNe3Q8bfJB0pzj03tMgjeVblq/FdAB
	 Y48sJYPJDI/SzoOX+cXdM6lyeNYzUI9+QjaoAFrzJQbRiOD1z8xShZRvw5Q+NfjcCFF3E
	 BIqKNPJs1rYaAATZt+w+4wOkTVh7qOtExs9eTzbDr+XPMCJuOUdNHasJY4tXWnHR+Iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797377032;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Date:From:To:
	 CC:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Originating-IP:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version;
	bh=2QOSFe1witWG6lkfnAgFTSaGlz+iZvHrUb1kuDK6iHc=;
	b=i+05jBz+uMcESiBSKkmiwWnh9mX/717X0n5Pd/t0ZWKjKZF6MjEUx4NjI77cdxyYGxyx
	 yAyPqwowx71KGu5YHrwqW2Aze4GAvBwkfkgRjlgfD8s9YHgNxhJRdndVg84r5Bx7PsLCi
	 9AqibvMVUaLbYCFUktQIScjTkw5BC+RioXhhXRVrx3YrTYPXIR0oi9xkEgW1X133Zx73J
	 qf0ZGgQ2braXz+681tTBMSPugpDRkP9Fc/+2fiyEhgYgJFrfL4j5+lRnWP36dwFziyr4M
	 d20eJyR3O2wXJvh/JiSku8BlFDdEU2K7D3qL1LG+iM5VMFWBljh0bpTw0t6fE+uOQDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=S5bRdpmq;
	arc=none smtp.remote-ip=67.231.145.42
Received: from mx0a-00082601.pphosted.com (mx0a-00082601.pphosted.com [67.231.145.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39076606A687
	for <virtualization@lists.linux.dev>; Tue, 15 Dec 2026 23:23:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39076606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=S5bRdpmq
Received: from pps.filterd (m0044010.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFLFx3K2404474;
	Tue, 15 Dec 2026 15:23:48 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pps82601-s2048-2026-q3; bh=2QOSFe1witW
	G6lkfnAgFTSaGlz+iZvHrUb1kuDK6iHc=; b=S5bRdpmq47+dOhAAP/qX2o16MFq
	nQxfSwyqL63hxmVQlK6RVZ2gWUnAK1JzlxPojqtPL9GFDOutIvCbuaIuxWxMmdq2
	PUG+Xoo+fu0Dxw+/HgskjZpmSQPKA6ojsCfwY26DrT9k9w07uQhgSkffMfFNmzZA
	Xv9cfMCmLQ26kJRUBarEGsOLyuzhA8gCbNqy/pdVHTdFi6aW74HlZ93GHTWkapgv
	5lIFzY3WWtaP2k1fTiL6wh6WpiRaAYr1+BWrr+Tp73xgiv7LQvsAqx1EplOpneCi
	URmGxPAbRYiH/ZeyBGEnse+ZgVxda5quqoMi4IWBqg9Q3rqTn09NGeuA8vg==
Received: from maileast.thefacebook.com ([163.114.135.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jh2f2df5n-6
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT);
	Tue, 15 Dec 2026 15:23:48 -0800 (PST)
Received: from localhost (2620:10d:c0a8:1b::2d) by mail.thefacebook.com
 (2620:10d:c0a9:6f::8fd4) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.2.2562.58; Tue, 15 Dec
 2026 23:23:48 +0000
Date: Tue, 15 Dec 2026 15:23:46 -0800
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
Subject: Re: [PATCH net 2/4] selftests/vsock: parametrize
 __test_loopback_two_netns()
Message-ID: <ayHMAvpJCRwXP2Sb@devvm29614.prn0.facebook.com>
References: <20261215-vsock-ns-loopback-seqpack-v1-0-c9a98e4aeb34@rbox.co>
 <20261215-vsock-ns-loopback-seqpack-v1-2-c9a98e4aeb34@rbox.co>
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
In-Reply-To: <20261215-vsock-ns-loopback-seqpack-v1-2-c9a98e4aeb34@rbox.co>
X-Proofpoint-ORIG-GUID: I898mwUMtsVmW5bb-R1nWa9qghdR3vHK
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA5MyBTYWx0ZWRfX5wTGSW1axryO
 J7MN7Sekqm5HlClV6GkYwAL3CyZrZpFgxqtlyymF9NQ1frQtgGp7QhT7FJJVKjoWcbI9oE/hIvI
 ASFJkYqzYEZrCY18X2Ccw/cA1DYk6Ss=
X-Authority-Analysis: v=2.4 cv=Yp6a1IYX c=1 sm=1 tr=0 ts=6b21cc04 cx=c_pps
 a=MfjaFnPeirRr97d5FC5oHw==:117 a=MfjaFnPeirRr97d5FC5oHw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=7x6HtfJdh03M6CCDgxCd:22 a=8elwO82fXORLTBIkMd32:22 a=VabnemYjAAAA:8
 a=_qM4B4zHKbt1hJF8iqgA:9 a=CjuIK1q_8ugA:10 a=gKebqoRLp9LExxC7YDUY:22
X-Proofpoint-GUID: I898mwUMtsVmW5bb-R1nWa9qghdR3vHK
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA5MyBTYWx0ZWRfX777EYivvbv63
 fy8SNSWXijggqnqQ7S4J2a+3nhBCx8EqiwdEL7M0OHmEWF314Y0O5yMCesms79hcHIyQmZmvxmo
 xrOgtewiaCOk+IwZtt8tdOL/2CdoaVYOiVD/EGVhn0eigTplI6XMh271ateOV9Wr0Mmr80m0Ux4
 Snn7mn1dPgzKiEWPlCJyLx5a3zcbvtkB8OpM+zPj+c8NtD27+nFrtxPnkj1XHgmrlba4QHrrDyY
 F0HB+9/U+fpUwvHc00hn7bxCFjCwDOJWDfdQVDpn768IBL0clPiihKyhNB+d5Et77JTWIeKLzSu
 hBp29VWLPFcPZl+1DZ14u1fXn9RbW1CIeFap3sXmez40oP5p2wxneNGohWaYVwGTAVReWFdoQww
 kEwVPMrHjmBfsFXAoh6CGqROR2slE1huSftGrujDRE7ZDpxvkCuGV+UVB3k1d67zOrIBkZ/5+B4
 vWxdvnBrycL7sJ6OnbQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_04,2026-12-14_01,2025-10-01_01

On Tue, Dec 15, 2026 at 04:58:49PM +0100, Michal Luczaj wrote:
> Run socat with a caller-supplied socket type rather than the default
> SOCK_STREAM.
> 
> Signed-off-by: Michal Luczaj <mhal@rbox.co>
> ---
>  tools/testing/selftests/vsock/vmtest.sh | 21 ++++++++++++++++++---
>  1 file changed, 18 insertions(+), 3 deletions(-)
> 
> diff --git a/tools/testing/selftests/vsock/vmtest.sh b/tools/testing/selftests/vsock/vmtest.sh
> index e92a5a81539a..cc7e34f721b1 100755
> --- a/tools/testing/selftests/vsock/vmtest.sh
> +++ b/tools/testing/selftests/vsock/vmtest.sh
> @@ -1114,9 +1114,10 @@ test_ns_diff_local_vm_connect_to_local_host_fails() {
>  	return "${KSFT_FAIL}"
>  }
>  
> -__test_loopback_two_netns() {
> +__test_loopback_two_netns_sotype() {
>  	local ns0=$1
>  	local ns1=$2
> +	local sotype=$3
>  	local port=12345
>  	local result
>  	local pid
> @@ -1126,12 +1127,16 @@ __test_loopback_two_netns() {
>  	log_host "Launching socat in ns ${ns1}"
>  	outfile=$(mktemp)
>  
> -	ip netns exec "${ns1}" socat VSOCK-LISTEN:"${port}" STDOUT > "${outfile}" 2>/dev/null &
> +	ip netns exec "${ns1}" \
> +		socat VSOCK-LISTEN:"${port},socktype=${sotype}" STDOUT \
> +		> "${outfile}" 2>/dev/null &
>  	pid=$!
>  	host_wait_for_listener "${ns1}" "${port}" "vsock"
>  
>  	log_host "Launching socat in ns ${ns0}"
> -	echo TEST | ip netns exec "${ns0}" socat STDIN VSOCK-CONNECT:1:"${port}" 2>/dev/null
> +	echo TEST | ip netns exec "${ns0}" \
> +		socat STDIN VSOCK-CONNECT:1:"${port},socktype=${sotype}" \
> +		2>/dev/null
>  	terminate_pids "${pid}"
>  
>  	result=$(cat "${outfile}")
> @@ -1144,6 +1149,16 @@ __test_loopback_two_netns() {
>  	return 1
>  }
>  
> +__test_loopback_two_netns() {
> +	local -r SOCK_STREAM=1
> +	local rc0
> +
> +	__test_loopback_two_netns_sotype "$@" "$SOCK_STREAM"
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

Reviewed-by: Bobby Eshleman <bobbyeshleman@meta.com>
