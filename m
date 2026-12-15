Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.153.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797377722;
	b=lYaQVEdsFoHMdE6uzW6sNfNwqpZf1Ou6zfOA8LVtqTUflDNCq32p4FTmkEIYHxPBlN1F
	 WbEk8JraE5Vdhiu/xOG2hGR26v5FzUmLZHekT+Y2Wm2/pXezXo/W+3p1EZ3eX96JWFyEh
	 DwjODXf9eq6SLlaHX9s9rP8aknJFgq4qAlxk0DS6RHMYAHWS9KYM+TvW8doo+crgZyU0w
	 MkYSBAooZgrUiZnQOaFBzLc1hh2TtvwWkMHnuxnWqyBDjq2O/V2TMaSxXpnVMijlaXgoH
	 WteW8ndsbF6yeGJ7VQLX6DRfTtrCSgkgicZHFPcU+Q7e71Y9AoU7ckO2P2E/HdhoY7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797377722;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Date:From:To:
	 CC:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Originating-IP:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version;
	bh=qRqXYrgndtreibFHMLYztdknAzx2UGLVAUmlYWZOmq8=;
	b=QVVQdi9cekzuOfYVxlTCL1Rwu3Vo5RVmDRPLZtPGjg58J5CM9gFtvBsQOCiPYX6DJKf+
	 XqO2cPg0o0SnHuk0b+g7WNSdkEUAwtB2w7TLw1zNrzq6wreiJKji5Ijt+WM7pEaLQ26qZ
	 nVRCoP2E6s93WLPbWDcbh9K5+zj3Ww5i/5eNFi16CkR7737w0zpo99bwJ8tGYLVL3uJtq
	 6ZyG+qp1jgrVqp1y2YeQvV9yMS2AywccTdIexvoz94557CRKMF8xTe/1yO4qxuN+SWY5v
	 EinPA+2dn8gjksvJx2VWz/t+a+uXmiy8luSysD+jJu91Cwj9c4YAugyo1BvprWTRNmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=am08LKCU;
	arc=none smtp.remote-ip=67.231.153.30
Received: from mx0b-00082601.pphosted.com (mx0b-00082601.pphosted.com [67.231.153.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79239606A31F
	for <virtualization@lists.linux.dev>; Tue, 15 Dec 2026 23:35:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79239606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=am08LKCU
Received: from pps.filterd (m0148460.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFLGDaG3515250;
	Tue, 15 Dec 2026 15:35:16 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pps82601-s2048-2026-q3; bh=qRqXYrgndtr
	eibFHMLYztdknAzx2UGLVAUmlYWZOmq8=; b=am08LKCUGlp74FfGASZ/z6ePd1y
	IUXBTMwdCJLobVt36sFb6VJTyj9uNABmMyRJMMHL/MwDP2H4FESC4bffaS4Oy6TI
	ZRLjIylowJqq9oNepYtP5jwdZ3lqkCFPxPQ7e5DrrvYW49oGYy/UVY+ZYus8toL/
	aCEEsy21Vd7P1W0um6DjoSdbhqi4JHtJNHcyd3KAq+oo0++aAFypf9UGioFvC1Xn
	Xq82lbHBHzypoA2Et3EIrpqbjb2k7Rikn8Oa1qXE5/kOTsTKQIk0Ak/3EV3A5qcb
	q0WolCmYQOa+1YZBD1cmo2t3JGUsDtF9zoW+0Cnt3rFWJBmztBnzsebym2w==
Received: from mail.thefacebook.com ([163.114.134.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jk56v52kf-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT);
	Tue, 15 Dec 2026 15:35:16 -0800 (PST)
Received: from localhost (2620:10d:c085:108::150d) by mail.thefacebook.com
 (2620:10d:c08b:78::c78f) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.2.2562.58; Tue, 15 Dec
 2026 23:35:15 +0000
Date: Tue, 15 Dec 2026 15:35:14 -0800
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
Subject: Re: [PATCH net 4/4] selftests/vsock: extend loopback tests with
 SEQPACKET
Message-ID: <ayHOshd2bbXa6qvJ@devvm29614.prn0.facebook.com>
References: <20261215-vsock-ns-loopback-seqpack-v1-0-c9a98e4aeb34@rbox.co>
 <20261215-vsock-ns-loopback-seqpack-v1-4-c9a98e4aeb34@rbox.co>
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
In-Reply-To: <20261215-vsock-ns-loopback-seqpack-v1-4-c9a98e4aeb34@rbox.co>
X-Proofpoint-GUID: qLCugRMYibGLXhnDKX8U5IDtAZk5b46a
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA5MyBTYWx0ZWRfX5B/myQIpiWA7
 PU/RypmmtdzQBnac4v7/sdrm3EDYHiXCZg1zoEsx0ZVTvuGoCzlOrvArQeOAEw27DGqc1LwkRa7
 mIw+x19dh4Rupcy8yeKOEWvbhGyt02Q=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA5MyBTYWx0ZWRfX+Ka0kSnskajE
 srJBgjG4xmy4K8acuh03+eZPqsTN4rJZM7V1LVM5OsDP9BDAZ9kThbez/vsPe4qILvxTqmf7RkV
 zcrYFjMuvz2ixuycxLrIYJrsLPYMBlmac+BR6lVIHhe118cqI8WtJHG3PBAb70/bJhIZp8DWo8F
 YdevMWten/5LqE9wS0E9ZwnlUrk6xTVPNqobYMkcIvhKF80AAsNbAFgrSHZKOo6NRH3O3Rq8pqv
 NOdAsS/U2tQJiObPWReHz6aJ8y4HSnRJMprr5AgXOGdfLyoMVkkYg8oR87LyTnTeHrSRYozXzYX
 qc94z8B5+cfZtx5lGK2/LP4TRJKFIjlJhRlsktGYdMhZqdQKTRySfXUndq9BFpv5lvAP7tyUfsb
 CvSAG8Be5rPzoRwLjJQR/9HTGrzWyEJKYsxj9PJYNHYCJEWtrbdxVtZzjx54nHJVUp10wU2h4BH
 XKUIKLZjlzGFnGlXjPQ==
X-Proofpoint-ORIG-GUID: qLCugRMYibGLXhnDKX8U5IDtAZk5b46a
X-Authority-Analysis: v=2.4 cv=Q7BHcI2a c=1 sm=1 tr=0 ts=6b21ceb4 cx=c_pps
 a=CB4LiSf2rd0gKozIdrpkBw==:117 a=CB4LiSf2rd0gKozIdrpkBw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=7x6HtfJdh03M6CCDgxCd:22 a=JnKecZnUtZousrUlYMGU:22 a=VabnemYjAAAA:8
 a=S_926Y73eOJwT-5RjYwA:9 a=CjuIK1q_8ugA:10 a=gKebqoRLp9LExxC7YDUY:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_04,2026-12-14_01,2025-10-01_01

On Tue, Dec 15, 2026 at 04:58:51PM +0100, Michal Luczaj wrote:
> Test both SOCK_STREAM and _SEQPACKET.
> 
> Signed-off-by: Michal Luczaj <mhal@rbox.co>
> ---
>  tools/testing/selftests/vsock/vmtest.sh | 7 +++++--
>  1 file changed, 5 insertions(+), 2 deletions(-)
> 
> diff --git a/tools/testing/selftests/vsock/vmtest.sh b/tools/testing/selftests/vsock/vmtest.sh
> index efa36f56d8ca..761751fd8413 100755
> --- a/tools/testing/selftests/vsock/vmtest.sh
> +++ b/tools/testing/selftests/vsock/vmtest.sh
> @@ -1151,16 +1151,19 @@ __test_loopback_two_netns_sotype() {
>  
>  __test_loopback_two_netns() {
>  	local -r SOCK_STREAM=1
> +	local -r SOCK_SEQPACKET=5

nit: would love to best-effort approximate reverse christmas tree and
move this above SOCK_STREAM. We don't do it perfectly in vmtest.sh
everywhere so totally not a big deal, not worth resending IMHO.

>  	local exp_rc=$1
> -	local rc0
> +	local rc0 rc1
>  
>  	init_namespaces
>  	shift
>  
>  	__test_loopback_two_netns_sotype "$@" "$SOCK_STREAM"
>  	rc0=$?
> +	__test_loopback_two_netns_sotype "$@" "$SOCK_SEQPACKET"
> +	rc1=$?
>  
> -	if [[ "${rc0}" -eq "${exp_rc}" ]]; then
> +	if [[ "${rc0}" -eq "${rc1}" ]] && [[ "${rc0}" -eq "${exp_rc}" ]]; then
>  		return "${KSFT_PASS}"
>  	fi
>  
> 
> -- 
> 2.56.1
> 

Reviewed-by: Bobby Eshleman <bobbyeshleman@meta.com>
