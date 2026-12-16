Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.226.149.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442003;
	b=3DuIujgVcN9227slwUpYX/ttO5zrAjQEu55hsMFtPjP0PrM9HSGIxpN2GxQrxQpdGpUZ
	 Y0y/jRFFR6cbVhz9RJ/zC2FoIebGcclzFMKZ2Oe+FCJ/sjNND94FQJk6TrlT1DhL35BBr
	 g/2Ox1qVWte762CP8jXz/Kg4quNDtty/qro5uqb2NQ47bXUsS8JWDiaI40qKofGX+h6Hu
	 22E5v395Df34lHIEfUdffzjc6r4WEDs0VsDaMYe9jVVxLXuLJrQ4+KAiAf/fhYU8QIx2X
	 6Xq9z1RbJFLjvYH4UUlOns6yiHi6u4LlEtfQ24f5tsOUaH+tFsmnV6iEy9+2nI+ZQQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442003;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:From:Subject:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=eN0aKqvVZVhRZzAuXr4zpffJIwbcwY52oq5Q60eoICM=;
	b=PfvAxj9IJEN9zuyRS3eh24SmbhBh+CNkRLPUoHMOZaPEmk5ksJc1lyBRCzWOge+OHxs1
	 BWJFyhhKhvMGsZwzpN++KnMwBwrrNzbrwy0fyaT/tjaWE8OS0iRCcYqgjFRzZHJSGnlWJ
	 BDkZe2PflgAbydRZJeet3pHxHKsTN79j1SmI5iJIeLSQv2fiBGHrm8nWyr7lyeeex1Qoi
	 cmr/iAfcQjUNjRToKS4f8OB7s8Npa71lSCVqQf7MTbm5YbPP+hpXASFpAG0JxuFjIpAu2
	 GlTtDuMw0Ac495r+SJzYLrKJvzTne2rWn7AU+SNi4fZHKHo/+zcpbpLbz+qWleks7VQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rbox.co;
	spf=pass smtp.mailfrom=rbox.co;
	dkim=pass header.d=rbox.co header.i=@rbox.co header.a=rsa-sha256 header.s=selector1 header.b=THA5xl0p;
	arc=none smtp.remote-ip=185.226.149.37
Received: from mailtransmit04.runbox.com (mailtransmit04.runbox.com [185.226.149.37])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A431A606A324;
	Wed, 16 Dec 2026 17:26:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A431A606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rbox.co
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rbox.co
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rbox.co header.i=@rbox.co header.a=rsa-sha256 header.s=selector1 header.b=THA5xl0p
Received: from mailtransmit03.runbox ([10.9.9.163] helo=aibo.runbox.com)
	by mailtransmit04.runbox.com with esmtps  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256
	(Exim 4.93)
	(envelope-from <mhal@rbox.co>)
	id 1xdslx-006ieP-MT; Wed, 16 Dec 2026 18:26:37 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=rbox.co;
	s=selector1; h=Content-Transfer-Encoding:Content-Type:In-Reply-To:References:
	Cc:To:Subject:From:MIME-Version:Date:Message-ID;
	bh=eN0aKqvVZVhRZzAuXr4zpffJIwbcwY52oq5Q60eoICM=; b=THA5xl0pn+BVGpvly6fMt3PWvR
	uT2U7eZnkqJZFUTZSMeb05txDtEPS4oayw1wBS7DhWx/R5PDRK7LYZX6/BEJG2JRXhbAKOAJ1wr6O
	oSlPXRpjhX074t2cVSee5I0XaoBmySK8XIlC2iFZ5ouirJmz2G54Gx7AMMa5uZHaZ/1W1WBZ+m1uH
	BupnjDoTY02kvcnF/jZzTZUc53cf2o/bpNtj2vfX48zDHQJ7JPP1SfWeNLjLPj2ShVPixkpdT+6XR
	zp6XD6r0eme04bKhO2wSe0oSuF1mF+W7Ghe75GmGCcnS22F1LAQw6P1dCzwX45v494hGARtHH/d3G
	oy4G4NXg==;
Received: from [10.9.9.74] (helo=submission03.runbox)
	by mailtransmit03.runbox with esmtp (Exim 4.86_2)
	(envelope-from <mhal@rbox.co>)
	id 1xdsls-0005rJ-97; Wed, 16 Dec 2026 18:26:32 +0100
Received: by submission03.runbox with esmtpsa  [Authenticated ID (604044)]  (TLS1.2:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
	(Exim 4.95)
	id 1xdslm-00A3dQ-Iq;
	Wed, 16 Dec 2026 18:26:26 +0100
Message-ID: <04dee356-9085-40d7-8e59-faf773bc4a6c@rbox.co>
Date: Wed, 16 Dec 2026 18:26:25 +0100
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Michal Luczaj <mhal@rbox.co>
Subject: Re: [PATCH net 4/4] selftests/vsock: extend loopback tests with
 SEQPACKET
To: Stefano Garzarella <sgarzare@redhat.com>
Cc: Bobby Eshleman <bobbyeshleman@meta.com>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>,
 "Michael S. Tsirkin" <mst@redhat.com>, Shuah Khan <shuah@kernel.org>,
 virtualization@lists.linux.dev, netdev@vger.kernel.org,
 linux-kselftest@vger.kernel.org
References: <20261215-vsock-ns-loopback-seqpack-v1-0-c9a98e4aeb34@rbox.co>
 <20261215-vsock-ns-loopback-seqpack-v1-4-c9a98e4aeb34@rbox.co>
 <ayJJpnvh_J6aNBVl@sgarzare-redhat>
Content-Language: pl-PL, en-GB
In-Reply-To: <ayJJpnvh_J6aNBVl@sgarzare-redhat>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/16/26 09:21, Stefano Garzarella wrote:
> On Tue, Dec 15, 2026 at 04:58:51PM +0100, Michal Luczaj wrote:
>> Test both SOCK_STREAM and _SEQPACKET.
>>
>> Signed-off-by: Michal Luczaj <mhal@rbox.co>
>> ---
>> tools/testing/selftests/vsock/vmtest.sh | 7 +++++--
>> 1 file changed, 5 insertions(+), 2 deletions(-)
>>
>> diff --git a/tools/testing/selftests/vsock/vmtest.sh b/tools/testing/selftests/vsock/vmtest.sh
>> index efa36f56d8ca..761751fd8413 100755
>> --- a/tools/testing/selftests/vsock/vmtest.sh
>> +++ b/tools/testing/selftests/vsock/vmtest.sh
>> @@ -1151,16 +1151,19 @@ __test_loopback_two_netns_sotype() {
>>
>> __test_loopback_two_netns() {
>> 	local -r SOCK_STREAM=1
>> +	local -r SOCK_SEQPACKET=5
>> 	local exp_rc=$1
>> -	local rc0
>> +	local rc0 rc1
>>
>> 	init_namespaces
>> 	shift
>>
>> 	__test_loopback_two_netns_sotype "$@" "$SOCK_STREAM"
>> 	rc0=$?
>> +	__test_loopback_two_netns_sotype "$@" "$SOCK_SEQPACKET"
>> +	rc1=$?
> 
>  From LLM reviewing:
> 
> - M1 (vmtest.sh:1091,1112-1115): The SEQPACKET run binds port 12345 
>    right after the STREAM run. Two things make that racy:
>    - The old listener may still be alive. terminate_pids() only sends 
>      SIGTERM and never waits. The vsock bind table doesn't separate 
>      socket types (__vsock_find_bound_socket_net()), so the SEQPACKET 
>      listener can fail with EADDRINUSE.
>    - The wait for the listener doesn't notice. host_wait_for_listener 
>      checks ss | grep ":12345 ", which also matches the dying STREAM 
>      listener.
>    - Effect: In the *_fails tests the STREAM listener never accepts a 
>      connection, so it is always still alive when it gets SIGTERM. There 
>      the race produces the "expected" rc1=1, so the SEQPACKET check can 
>      pass without testing anything. In the *_ok tests the same race makes 
>      results flaky.
> 
> 
> @Bobby, @Michal Should we wait for terminations in terminate_pids() ?
> 
> That said, this should be a followup, so:
> 
> Reviewed-by: Stefano Garzarella <sgarzare@redhat.com>

Thanks. More LLM reviews just landed, and I think not having a MIPS-broken
test is worth posting v2. Will check if this SIGTERM race is of any concern.

Michal

