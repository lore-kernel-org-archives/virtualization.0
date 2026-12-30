Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.226.149.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798648571;
	b=j1unKEkLc0GMRO5iXDTq/FtzeiCqM/b0V+dtxxOqVgmkFXyjz+QH6x0Hk6QXvGq3i3+J
	 xfbqr7iS1IS+RrU8ckmI27sIOtGeUMamAqEAsdFuI4++YO0+A1dCmlvSqu9g3LqYWRk/d
	 v3KjOfgtqnqaxuE8eGlr0odlqjyNbt/PQfAQwxufUhRzg98GYSlQrxOzu+TcpHl1PkdnE
	 NpA1Mh5rZlMhvbWH+mpNWnXN2RcI+p82ChjYQDUSsScpwmWJ2m92cZdnnzPLMOJhbSDRt
	 oAaLzaCheM++T58m8XwXd4kaSzJx0n55fzyhkcYb/m0KLttTa1Crw7SodHLi/KCiQQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798648571;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:From:Subject:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=KUqKBzz2aEyFHJUPZD00BNpJWQcoO/L/1M3Vgs8lktU=;
	b=TATjtztU7pZfDoD/l6CkNm1/1B6MM2bfpcVa+sqbuzXCzRQXb1Tct5tWxgrYBWLAIqtV
	 z2pQvSn8MaB68835vJh4ZGSNExWNA/8Y/dGNSPwxYQzl9sJA/zGBjlrNxcrvZ5mMi1XT1
	 AuskrJ1pacQKdGk8Gz1qHUeSZqYhgJSScvZmYnoGH4AIH9sA5S6yoiYhNfMbicSqQEm1e
	 oag8mLePsmFBFZeQZJg6S9ZufC0am93NIsAHgfFHvWGqlsRW5KGFORSEQSDR5lNgXWONR
	 5tTqL16ACPBZKcianP98dG4O1/MxkvvftUfP98AyooaBiScDT9uqtmORqUbrje3OMEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rbox.co;
	spf=pass smtp.mailfrom=rbox.co;
	dkim=pass header.d=rbox.co header.i=@rbox.co header.a=rsa-sha256 header.s=selector2 header.b=VceeIFlA;
	arc=none smtp.remote-ip=185.226.149.37
Received: from mailtransmit04.runbox.com (mailtransmit04.runbox.com [185.226.149.37])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47ED7606A686;
	Wed, 30 Dec 2026 16:36:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47ED7606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rbox.co
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rbox.co
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rbox.co header.i=@rbox.co header.a=rsa-sha256 header.s=selector2 header.b=VceeIFlA
Received: from mailtransmit02.runbox ([10.9.9.162] helo=aibo.runbox.com)
	by mailtransmit04.runbox.com with esmtps  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256
	(Exim 4.93)
	(envelope-from <mhal@rbox.co>)
	id 1xiweW-00CUhl-5I; Wed, 30 Dec 2026 17:35:52 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=rbox.co;
	s=selector2; h=Content-Transfer-Encoding:Content-Type:In-Reply-To:References:
	Cc:To:Subject:From:MIME-Version:Date:Message-ID;
	bh=KUqKBzz2aEyFHJUPZD00BNpJWQcoO/L/1M3Vgs8lktU=; b=VceeIFlAEdd+X29U4phnMgLWfk
	nXEMQvrBpS0K/E7NE8y1E0m9S8/YRe0BUborCYY4tRYDSKnQdXAIlTePVXileYdrK0hhLM0d28L8o
	H1O49nU08pfZyfq83UDwyYmmGhiWBKixcH4OBuiMWZ+KtAyEGT+jrEomvK1eRvy0FEdViiMKUZNZt
	4SI1pJMCS+7Ll0xuO2V8G/RZtHdeIbaQSfY3SABhgimuASlFbCIfzDiYWuVhr1h+MOdISYNY5V+Il
	U3UXsC9Yt666viecfHzlod7YUs0UuF4UCQkomMH2QJ2W4SlGj9+LK1rdPewsgj0AuUQbOJGgwVpVP
	n3SCfksA==;
Received: from [10.9.9.72] (helo=submission01.runbox)
	by mailtransmit02.runbox with esmtp (Exim 4.86_2)
	(envelope-from <mhal@rbox.co>)
	id 1xiweP-0002hb-Oa; Wed, 30 Dec 2026 17:35:45 +0100
Received: by submission01.runbox with esmtpsa  [Authenticated ID (604044)]  (TLS1.2:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
	(Exim 4.95)
	id 1xiweB-008fC0-Da;
	Wed, 30 Dec 2026 17:35:31 +0100
Message-ID: <6861e5c1-bfc2-4c42-a2a2-82afe3bf2580@rbox.co>
Date: Wed, 30 Dec 2026 17:35:25 +0100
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
Subject: Re: [PATCH net v2 2/5] selftests/vsock: make terminate_pids()
 synchronous
To: Bobby Eshleman <bobbyeshleman@meta.com>
Cc: Stefano Garzarella <sgarzare@redhat.com>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>,
 "Michael S. Tsirkin" <mst@redhat.com>, Shuah Khan <shuah@kernel.org>,
 virtualization@lists.linux.dev, netdev@vger.kernel.org,
 linux-kselftest@vger.kernel.org
References: <20261217-vsock-ns-loopback-seqpack-v2-0-27b740ab40e6@rbox.co>
 <20261217-vsock-ns-loopback-seqpack-v2-2-27b740ab40e6@rbox.co>
 <ayxMjdPpS8euv88v@devvm29614.prn0.facebook.com>
Content-Language: pl-PL, en-GB
In-Reply-To: <ayxMjdPpS8euv88v@devvm29614.prn0.facebook.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/23/26 23:34, Bobby Eshleman wrote:
> On Thu, Dec 17, 2026 at 10:33:46PM +0100, Michal Luczaj wrote:
>> Cleanup kill()s socat and returns immediately, without reaping it. Between
>> the signal and the actual exit, socat may still hold some shared resources
>> (e.g. port number), so the next iteration can fail. Fix that theoretical
>> flakiness: wait for the process to exit.
>>
>> Signed-off-by: Michal Luczaj <mhal@rbox.co>
>> ---
>> Note: one unusual user of terminate_pids() is `vm_ssh ...` cleanup in
>> check_ns_delete_doesnt_break_connection(). Should it be handled solely by
>> terminate_pidfiles()?
> 
> I can't remember exactly anymore, but I vaguely recall there being a
> reason for its usage of terminate_pids(). Very possible
> terminate_pidfiles() would handle whatever issue was being solved too,
> but not sure.

For "vm_ssh ... &" terminate_pids() sends signal to subshell that executes
vm_ssh(), not the ssh itself, right? Subshell dies, ssh gets re-parented to
init. It terminates later when qemu goes down and connection is lost. So I
guess it's all good after all.

thanks,
Michal

