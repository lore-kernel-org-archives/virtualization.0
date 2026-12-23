Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.145.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798065813;
	b=1IyAwx1XgnDYDMFDDXNnt9bnX/HHiEvdVy348dxostzcSZS520TLu3wam2R8SRqsCQ4P
	 kQxNAaTqzmh6kgyqqeb4pC9/8nvnwrWLJ9hBvJ5upT9ZEv3q/gRTIferndab6njN+uTid
	 OCJ6wBo07KFPyLvLVYYvzhRAcl8BbLFqJhJ7MNipoBK6wKkwhJpq0nFaK5LUt+B5bdBDr
	 3EVc+ahNHzdADASTJeopujzsLx9vLZKsFDKAVoB3y93yhBlOndLXbl1OKn18myqbfUfV9
	 WGzlHcxnkXoAtZaZxuJmOFySZiyGEn5bcl+J/cHazFQnhgpURBp7BQXBxYPHIqVB87g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798065813;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Date:From:To:
	 CC:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Originating-IP:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version;
	bh=dOl9M1mUwTjzVrlx+yUnCAP3NX4gp+Y6ABd9qDeYDb8=;
	b=TUML0S6RyRe+Lb3o38d5BXfOjbf4UT9Pf3mGWJsorrUjm7ayv4MnyIu7WxXz0+SVBrQ9
	 xB9Qd2JEVVWJuaDNT6lTkKaKLHSEicTy/dIo2ICzvJVEL9wGXyrvIbteNnMO4aO1RcjLR
	 QrPMKYPBelESbRm0IfpdC9N1mZkCNxxZf69n5QA8w/TRonangClHNUyhDAjpgxA6A6jI+
	 UeFbHPNpuME0Tl1839B39nmTQIjKgTXHQATzr78Z3/C6/SNLRk1AFcwyMUt1RhHHAMi/Y
	 4JbhnF4t0jqgwySuc7hx2dqIoY8WxeTnMBawozDZReMGKGJ7c16DpLeBv1zfRIYlfsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=g0VyY1m2;
	arc=none smtp.remote-ip=67.231.145.42
Received: from mx0a-00082601.pphosted.com (mx0a-00082601.pphosted.com [67.231.145.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B649606A31A
	for <virtualization@lists.linux.dev>; Wed, 23 Dec 2026 22:43:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B649606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=g0VyY1m2
Received: from pps.filterd (m0528009.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BNJNrNE1271615;
	Wed, 23 Dec 2026 14:43:29 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pps82601-s2048-2026-q3; bh=dOl9M1mUwTj
	zVrlx+yUnCAP3NX4gp+Y6ABd9qDeYDb8=; b=g0VyY1m2MUDkOi5r5D1mOIGJQbI
	JGmSTpdJ+2O1DzVbGcKOknMrr8r5dPHo88wsmM8vkj/eoD84joMmxznyfRmPGYyF
	79zbIsg1CCSL9ziB8GF7hH/kmHr6XnX1uU6fVTh0hnOepKztU9+boQtJInt6OT6k
	g1RqZfb7NBlYyjQT2+YLNafNWEBRWG9O7/iwhmOY+ZoO6bN46vBJUW2bHXiEnow7
	Y276SYsJ9LIaxDsNRSS+VH0TG3G+d2gHG4VtqxRS7wpvexJwfWVKY/6QTLU76YJF
	ugnh2//H1gAgrtIwTNNezVNziXwY3iSBEB4Qs1T27SfGBo+jdkVf/TgcD8Q==
Received: from maileast.thefacebook.com ([163.114.135.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jqxwu7cec-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT);
	Wed, 23 Dec 2026 14:43:29 -0800 (PST)
Received: from localhost (2620:10d:c0a9:76::a532) by mail.thefacebook.com
 (2620:10d:c0a9:6f::237c) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.2.2562.58; Wed, 23 Dec
 2026 22:43:28 +0000
Date: Wed, 23 Dec 2026 14:43:27 -0800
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
Subject: Re: [PATCH net v2 5/5] selftests/vsock: extend loopback tests with
 SEQPACKET
Message-ID: <ayxOj2CP7Zqyjh/j@devvm29614.prn0.facebook.com>
References: <20261217-vsock-ns-loopback-seqpack-v2-0-27b740ab40e6@rbox.co>
 <20261217-vsock-ns-loopback-seqpack-v2-5-27b740ab40e6@rbox.co>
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
In-Reply-To: <20261217-vsock-ns-loopback-seqpack-v2-5-27b740ab40e6@rbox.co>
X-Proofpoint-GUID: 8x3-7RYJW55E6nCLlMgJSDdIktqm4arp
X-Authority-Analysis: v=2.4 cv=P6+vFSAu c=1 sm=1 tr=0 ts=6b2c4e91 cx=c_pps
 a=MfjaFnPeirRr97d5FC5oHw==:117 a=MfjaFnPeirRr97d5FC5oHw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=7x6HtfJdh03M6CCDgxCd:22 a=U_y8lYiYyhHBU5rMqhb2:22 a=VabnemYjAAAA:8
 a=_IqQUyMUgFkd4DQBbSIA:9 a=CjuIK1q_8ugA:10 a=gKebqoRLp9LExxC7YDUY:22
X-Proofpoint-ORIG-GUID: 8x3-7RYJW55E6nCLlMgJSDdIktqm4arp
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDA4OCBTYWx0ZWRfX4m/0lU/GEvIR
 oj3KvfhgJPiW4ICVU5qbcd1WVt6ICYBFxlIf1Q91A+d49WcXM7iXK+B+CKtjwExjiDsYB4vB46q
 8nym/k8Y2uzhKmAJptb5uA49RLXg1dk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDA4OCBTYWx0ZWRfX2Otq2Bcid9a0
 +LmjgUCjy2VP2XssX9XaWeivo5h+upogYHuSReaei+XtFcNYH1VfB4CT9aMYqFalGB5c4jqm5j1
 Ii4HFTHa1hHoYETwwyO3t4PJQcX8xo8WmdXJ4zBxvDOvUE40zeCD6K0o350Q6MHZLiJsdksfMJ3
 qFd4ScnbBmnFrQdhAksNBDmkNjcP0xUClwxVh2BIs9gINOwA5sPK0vIKR4wZ1dpM71CPFlIoa4I
 wohOL1OXRpPFntNKJHnYTvb4VJkAQro38SIug0Nv5wZlIDIVHHiKI1dB1ZtP0J/IncPHH0AKOQj
 EcZX4Du18vBDL+S0j56JD4Yjr3VfB/xbhodZfGFtZsbLj1REHbn6bdLKqpxg1RDBqz9GfHDFr0M
 5E2O6/k1c4KfX0ujaB69Ccf2p35wQjpoHv6B/INJ0LcmupcKaB3KWJDUqExs8Ss3j/qhAfTVttH
 YJIQA858IMd96R4vmhw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_06,2026-12-23_01,2025-10-01_01

On Thu, Dec 17, 2026 at 10:33:49PM +0100, Michal Luczaj wrote:
> Test both SOCK_STREAM and _SEQPACKET.
> 
> Signed-off-by: Michal Luczaj <mhal@rbox.co>
> ---
>  tools/testing/selftests/vsock/vmtest.sh | 8 ++++++--
>  1 file changed, 6 insertions(+), 2 deletions(-)
> 
> diff --git a/tools/testing/selftests/vsock/vmtest.sh b/tools/testing/selftests/vsock/vmtest.sh
> index a7ddf0837986..771e4dddd64f 100755
> --- a/tools/testing/selftests/vsock/vmtest.sh
> +++ b/tools/testing/selftests/vsock/vmtest.sh
> @@ -1156,7 +1156,7 @@ __test_loopback_two_netns_sotype() {
>  __test_loopback_two_netns() {
>  	local exp_rc=$1
>  	shift
> -	local rc0
> +	local rc0 rc1
>  
>  	init_namespaces
>  
> @@ -1166,7 +1166,11 @@ __test_loopback_two_netns() {
>  	__test_loopback_two_netns_sotype "$@" ""
>  	rc0=$?
>  
> -	if [[ "${rc0}" -eq "${exp_rc}" ]]; then
> +	# SOCK_SEQPACKET
> +	__test_loopback_two_netns_sotype "$@" "socktype=5"
> +	rc1=$?
> +
> +	if [[ "${rc0}" -eq "${rc1}" ]] && [[ "${rc0}" -eq "${exp_rc}" ]]; then
>  		return "${KSFT_PASS}"
>  	fi
>  
> 
> -- 
> 2.56.1
> 

Reviewed-by: Bobby Eshleman <bobbyeshleman@meta.com>
