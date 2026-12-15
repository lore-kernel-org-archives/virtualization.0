Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.153.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797377208;
	b=FIHPtE9FGSdY57StpV+kCu3swFvUwQz1vqAygeL/n0DvQ3J6mrgtdSAWCTGAhMM7JHNk
	 4NHdhJ3r/KUK2K9GFafvWa0Xl4KQ5C0MjLt72fwCvelpbXu5U2nyAEWg/gvoPhssKN0a/
	 NaS7aC0fSNLUoigYaGz+OKroonXixGAPt/WSl+NqCuKuw3SqGgKafyB7W/eenvkMZNPhU
	 W4g8Ja8NEbJyWHmXycVduMDgdsBC+qSekAuX6gAUAN9CQow5FTydoS21QdBKLGP01h4Ti
	 jhXtUzf/QlNhmxBYK922P3TLoIv4ouM0/7+t6V/lbsPRXIBqC4RnxMuwdfBn8Pb5wXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797377208;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Date:From:To:
	 CC:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Originating-IP:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version;
	bh=SrJLCKSqBja55dU/b9WBvSLCnnFVLZXdO08/d//2GYs=;
	b=07ys/X1jqIh93+4a66B9OqeIcB6cMvQ83ttAImJHOwATyZTraFhjszGd0ek9S4kY6aVo
	 3dBVzl4BzffH4FKd+X0wlYXMHGQPAn5ooRTkp+uGuAvZeUZ9AfaICUaz0eR62kZkZgVty
	 385LzX1jv3kkktr+Ew2a5D6UM1EKFg6d/JXwPepoiyUuTMw8gIDD+/MAyrNlDrTj5LlMn
	 1tqXVbr0fadMweTAP8yTJBrOZvcTzBbI5gNDOqY7Wj26MMjrLtctU+HC5Alh8mWlOxds2
	 E8qkGhcY/IyaHJBi4r4slYxZ+qSVIR+u+kViEMUvv703lQNhu7cHndN+Z6wGGFFJhIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=b9uC1Jvg;
	arc=none smtp.remote-ip=67.231.153.30
Received: from mx0a-00082601.pphosted.com (mx0b-00082601.pphosted.com [67.231.153.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D6B7606A31D
	for <virtualization@lists.linux.dev>; Tue, 15 Dec 2026 23:26:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D6B7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=b9uC1Jvg
Received: from pps.filterd (m0001303.ppops.net [127.0.0.1])
	by m0001303.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6BFLFXlJ447791;
	Tue, 15 Dec 2026 15:26:43 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pps82601-s2048-2026-q3; bh=SrJLCKSqBja
	55dU/b9WBvSLCnnFVLZXdO08/d//2GYs=; b=b9uC1JvgF6h8N66N2WzWioiz26g
	bEryHcSBPZ9Uv0IK7j4Py+zr0jwh1zRp7Gpz8xrHAp3DirRJi/fMGP1j5Wrfe1oW
	ybLGrSYnH8W12P/um3cxfRSqXZ95taQaTWQjZ5uc5AbG7i5yzlf+rSJhnwzGwdST
	ibyDSqH5KJKydy1M61SiH/k0qrqdeN73qga+ZwlsjW8iIEw5vjnlCQhNAjkz/1XE
	ShBRF3zTZgq+NFby/ir+b44or7xC/9wuMIxNl/tp8acEAfPXiXMl2F4VXxdZcDw7
	N+imhjCHBAQtCzXwNzU6lrAPRDfRV6XbmvjTelzM/ZSaiDGp2o0pf/cQa6A==
Received: from maileast.thefacebook.com ([163.114.135.16])
	by m0001303.ppops.net (PPS) with ESMTPS id 4jkd5592x6-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT);
	Tue, 15 Dec 2026 15:26:42 -0800 (PST)
Received: from localhost (2620:10d:c0a8:1c::11) by mail.thefacebook.com
 (2620:10d:c0a9:6f::8fd4) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.2.2562.58; Tue, 15 Dec
 2026 23:26:42 +0000
Date: Tue, 15 Dec 2026 15:26:40 -0800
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
Subject: Re: [PATCH net 3/4] selftests/vsock: simplify loopback tests
Message-ID: <ayHMsEH96FgxXPgf@devvm29614.prn0.facebook.com>
References: <20261215-vsock-ns-loopback-seqpack-v1-0-c9a98e4aeb34@rbox.co>
 <20261215-vsock-ns-loopback-seqpack-v1-3-c9a98e4aeb34@rbox.co>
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
In-Reply-To: <20261215-vsock-ns-loopback-seqpack-v1-3-c9a98e4aeb34@rbox.co>
X-Proofpoint-GUID: I3UJvynVNpXODzaZeInqBImPD0f2RfkK
X-Proofpoint-ORIG-GUID: I3UJvynVNpXODzaZeInqBImPD0f2RfkK
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA5MyBTYWx0ZWRfX/RQYe1fxDP23
 9+YisSo59grT9c0Ubm1AnAZJ4k2UjpyICD4Lrf+QnuJMDrnp/75V8tZoZTzaY+9HXiC4jyJIXF8
 BUDtYTpPO76ntCEg7ODmZTiXJ++VLu8=
X-Authority-Analysis: v=2.4 cv=KaxHIgYD c=1 sm=1 tr=0 ts=6b21ccb2 cx=c_pps
 a=MfjaFnPeirRr97d5FC5oHw==:117 a=MfjaFnPeirRr97d5FC5oHw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=7x6HtfJdh03M6CCDgxCd:22 a=_78whYxrdx1mplLwxq1U:22 a=VabnemYjAAAA:8
 a=p82K4lYk2V2Aafn2va8A:9 a=CjuIK1q_8ugA:10 a=gKebqoRLp9LExxC7YDUY:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA5MyBTYWx0ZWRfXwrHp6mnXB4/D
 blWPl0iXrO7kjbZX/VDKxmk8eQC2EK800AQDiPInIV5KB4hKweplK4MKw/LKujCuW6rui2HbpcT
 fzlY2naipluDKE7IEIGh9AZ3nr4Wgn+mzPdS5f/i8W0SHnNDlkINqOS3miu+/jN+2iNHq3vFRwZ
 gxNKlWVbHBL7vwmrjCMdPygkg39sP5vV2d+MS+pXcDVhnd3NqtLvkyBs/twp00S3/prE7IS+WJD
 QgAd6bGkIQsMArBpTNOCe3COBcOS+GlixE3qNGynpsRkLhQw4h1m7anJHpmaJiLB7WqwycMbYfH
 egGjPYZYAmbSBccefooUjz3O7LUVXhRbuJORVcj9heySy1Wsu7po9ZCOSVVzr/67eTOIDGaDtHg
 9ljsI+jZXvt2bqDRGms3a4QxsF4oMVPwH4jZyXJNxoL3mZJmJRwiFHlHvGi9bzuv3XWqMK66/nS
 MLSa+bFmHaiF/h+B6NA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_04,2026-12-14_01,2025-10-01_01

On Tue, Dec 15, 2026 at 04:58:50PM +0100, Michal Luczaj wrote:
> Let __test_loopback_two_netns() take the expected test result so the
> passing and failing cases can share the logic. Fold in init_namespaces().
> 
> Signed-off-by: Michal Luczaj <mhal@rbox.co>
> ---
>  tools/testing/selftests/vsock/vmtest.sh | 48 +++++++++------------------------
>  1 file changed, 13 insertions(+), 35 deletions(-)
> 
> diff --git a/tools/testing/selftests/vsock/vmtest.sh b/tools/testing/selftests/vsock/vmtest.sh
> index cc7e34f721b1..efa36f56d8ca 100755
> --- a/tools/testing/selftests/vsock/vmtest.sh
> +++ b/tools/testing/selftests/vsock/vmtest.sh
> @@ -1151,62 +1151,40 @@ __test_loopback_two_netns_sotype() {
>  
>  __test_loopback_two_netns() {
>  	local -r SOCK_STREAM=1
> +	local exp_rc=$1
>  	local rc0
>  
> +	init_namespaces
> +	shift

nit: would be nice for shift to come right after the assign/declaration
blocks / before function calls. Definitely not worth resending for
though.

> +
>  	__test_loopback_two_netns_sotype "$@" "$SOCK_STREAM"
>  	rc0=$?
>  
> -	return "$rc0"
> -}
> -
> -test_ns_diff_global_to_local_loopback_local_fails() {
> -	init_namespaces
> -
> -	if ! __test_loopback_two_netns "global0" "local0"; then
> +	if [[ "${rc0}" -eq "${exp_rc}" ]]; then
>  		return "${KSFT_PASS}"
>  	fi
>  
>  	return "${KSFT_FAIL}"
>  }
>  
> -test_ns_diff_local_to_global_loopback_fails() {
> -	init_namespaces
> -
> -	if ! __test_loopback_two_netns "local0" "global0"; then
> -		return "${KSFT_PASS}"
> -	fi
> +test_ns_diff_global_to_local_loopback_local_fails() {
> +	__test_loopback_two_netns 1 "global0" "local0"
> +}
>  
> -	return "${KSFT_FAIL}"
> +test_ns_diff_local_to_global_loopback_fails() {
> +	__test_loopback_two_netns 1 "local0" "global0"
>  }
>  
>  test_ns_diff_local_to_local_loopback_fails() {
> -	init_namespaces
> -
> -	if ! __test_loopback_two_netns "local0" "local1"; then
> -		return "${KSFT_PASS}"
> -	fi
> -
> -	return "${KSFT_FAIL}"
> +	__test_loopback_two_netns 1 "local0" "local1"
>  }
>  
>  test_ns_diff_global_to_global_loopback_ok() {
> -	init_namespaces
> -
> -	if __test_loopback_two_netns "global0" "global1"; then
> -		return "${KSFT_PASS}"
> -	fi
> -
> -	return "${KSFT_FAIL}"
> +	__test_loopback_two_netns 0 "global0" "global1"
>  }
>  
>  test_ns_same_local_loopback_ok() {
> -	init_namespaces
> -
> -	if __test_loopback_two_netns "local0" "local0"; then
> -		return "${KSFT_PASS}"
> -	fi
> -
> -	return "${KSFT_FAIL}"
> +	__test_loopback_two_netns 0 "local0" "local0"
>  }
>  
>  test_ns_same_local_host_connect_to_local_vm_ok() {
> 
> -- 
> 2.56.1
> 

LGTM.

Reviewed-by: Bobby Eshleman <bobbyeshleman@meta.com>
