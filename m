Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.181.183.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797593960;
	b=meCG7MrDWfMN5wejxpLOYRo04/WkOu/qIMpTxhMhsvoiwmt/8jHgW+e0+y5yGyBAuKaP
	 0JB864Lb14y4vma3RwsVMOXsOqpprUUVYxoISIDahvW6ZFIUmxQOHblFwwMMUxowVg3zY
	 XC5NnLL5JXWwrR/13oxFlugEWcKa+XXOIg8ZpEP55G/yqx/ZXvSXmDJO7ytd2uNXKzoPf
	 MhpEik7ZrCt/6BK/wOBH68G8JI7g9fVJKKuX9yOsRnrRK2GaoRHFTBWBxAb6oRwy6vf6A
	 DjpeuNkqYX8Ro+BkWaIZX+8eP3sC55sCvIZMr3rtmsqyT6cgyokx0UZ6LT6fTp4ez7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797593960;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:CC:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Originating-IP:X-ClientProxiedBy:
	 X-KSMG-AntiPhishing:X-KSMG-AntiSpam-Auth:
	 X-KSMG-AntiSpam-Envelope-From:X-KSMG-AntiSpam-Info:
	 X-KSMG-AntiSpam-Interceptor-Info:X-KSMG-AntiSpam-Lua-Profiles:
	 X-KSMG-AntiSpam-Method:X-KSMG-AntiSpam-Rate:X-KSMG-AntiSpam-Status:
	 X-KSMG-AntiSpam-Version:X-KSMG-AntiVirus:X-KSMG-AntiVirus-Status:
	 X-KSMG-KATA-Status:X-KSMG-LinksScanning:X-KSMG-Message-Action:
	 X-KSMG-Rule-ID;
	bh=IqgD+oOxwTc5x2h0yNcSPCs+SXj6wV8Y89CqOkpaIH0=;
	b=BumMxbjdbUjtXG3AenYSvIxELlFR//kvKsoftnAuL6LphhKV0xiJrRcTnkc+cIeW7B9V
	 vfR7MJYDfVeNMxfdOIA3jfKDUmwrXx25Uei32FDOYTF62urhiiBL6Jjs3M6jF+YioouAZ
	 Nqvml886lD8Bp7AkZqjznA4weZR7dZQ13ktnSUY+zpjE2KB+8HcZiRdioqNFt4enDqK6m
	 dW9NmdGRm5EPtU65gxxfQzvtqnfy9zbRWrs0DEUiOIlmj4eLyrsZFVsRbJyJL6yayu71g
	 KE3sAWdBvRK4RPfp0+wYZPZJblipCkBpCgpWKGDTK0gy2InszL5O+UWY1GVcHoYxF5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=salutedevices.com;
	spf=pass smtp.mailfrom=salutedevices.com;
	dkim=pass header.d=salutedevices.com header.i=@salutedevices.com header.a=rsa-sha256 header.s=post header.b=Ir6hrjei;
	arc=none smtp.remote-ip=95.181.183.35
Received: from mx5.sberdevices.ru (mx5.sberdevices.ru [95.181.183.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D2F9606A32F
	for <virtualization@lists.linux.dev>; Fri, 18 Dec 2026 11:39:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D2F9606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=salutedevices.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=salutedevices.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=salutedevices.com header.i=@salutedevices.com header.a=rsa-sha256 header.s=post header.b=Ir6hrjei
Received: from p-antispam-ksmg-gc-msk01.sberdevices.ru (localhost [127.0.0.1])
	by mx5.sberdevices.ru (Postfix) with ESMTP id 3429B240014;
	Fri, 18 Dec 2026 14:39:11 +0300 (MSK)
DKIM-Filter: OpenDKIM Filter v2.11.0 mx5.sberdevices.ru 3429B240014
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=salutedevices.com;
	s=post; t=1797593951;
	bh=IqgD+oOxwTc5x2h0yNcSPCs+SXj6wV8Y89CqOkpaIH0=;
	h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type:From;
	b=Ir6hrjeimbfjWcnEUfwnOM11d+bvbr70zZ3dHh1cB4T+n6/HRy7mQo4pect7OoKEs
	 /QLsKMMJrv6BIqsvvmApdMrFak80EpnesNnyTO2Azy3G6L1PmP6YSAjCHYy2HAdBou
	 KXLQpi5nJzJunQ8secY0YrOR1wd/DWprLiPyeXJylyIHb6EWWgY0sUhvg912zjQKC4
	 IeTNkkVHJZmHvtIATeEedfRElIvqSrjfQIoNk7IC233guOCML/Enc/McjFrgsrPoO0
	 W5Rtc1DZmN0D24vB591uRXw1YssTbYfRcHrUnG0ByPMRhPzujZtiG9/hpp32qKlEih
	 qnVbZ4AcCxjeA==
Received: from smtp.sberdevices.ru (p-exch-cas-s-m2.sberdevices.ru [172.16.210.3])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(Client CN "*.sberdevices.ru", Issuer "Russian Trusted Sub CA" (not verified))
	by mx5.sberdevices.ru (Postfix) with ESMTPS;
	Fri, 18 Dec 2026 14:39:09 +0300 (MSK)
Message-ID: <0742f2c6-937d-4124-a800-7b1050518c2a@salutedevices.com>
Date: Fri, 18 Dec 2026 14:39:00 +0300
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
Subject: Re: [PATCH net 2/3] vsock/test: handle readv errors and EOF
To: <zhaoguohan@kylinos.cn>, <sgarzare@redhat.com>, <bobbyeshleman@meta.com>
CC: <virtualization@lists.linux.dev>, <netdev@vger.kernel.org>
References: <20261214061241.84361-1-zhaoguohan@kylinos.cn>
 <20261214061241.84361-3-zhaoguohan@kylinos.cn>
Content-Language: ru
From: Arseniy Krasnov <avkrasnov@salutedevices.com>
In-Reply-To: <20261214061241.84361-3-zhaoguohan@kylinos.cn>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: p-exch-cas-s-m2.sberdevices.ru (172.16.210.3) To
 p-exch-cas-s-m2.sberdevices.ru (172.16.210.3)
X-KSMG-AntiPhishing: NotDetected
X-KSMG-AntiSpam-Auth: dkim=none
X-KSMG-AntiSpam-Envelope-From: avkrasnov@salutedevices.com
X-KSMG-AntiSpam-Info: LuaCore: 139 0.3.139 774ac3deb691ec43dc651ed21a61d7679e3f8555, {diag_burst_silent}, {Tracking_from_domain_doesnt_match_to}, d41d8cd98f00b204e9800998ecf8427e.com:7.1.1;127.0.0.199:7.1.2;smtp.sberdevices.ru:7.1.1,5.0.1;salutedevices.com:7.1.1, {Tracking_test_seen_ips_negative}, {Tracking_test_seen_urls_domains_negative}, FromAlignment: s
X-KSMG-AntiSpam-Interceptor-Info: scan successful
X-KSMG-AntiSpam-Lua-Profiles: 208560 [Dec 18 2026]
X-KSMG-AntiSpam-Method: none
X-KSMG-AntiSpam-Rate: 0
X-KSMG-AntiSpam-Status: not_detected
X-KSMG-AntiSpam-Version: 6.1.1.29
X-KSMG-AntiVirus: Kaspersky Secure Mail Gateway, version 2.1.1.8310, bases: 2026/12/18 10:54:00 #29006043
X-KSMG-AntiVirus-Status: NotDetected, skipped
X-KSMG-KATA-Status: Not Scanned
X-KSMG-LinksScanning: NotDetected
X-KSMG-Message-Action: skipped
X-KSMG-Rule-ID: 5



12/14/26 09:12, zhaoguohan@kylinos.cn:
> From: Khan Zhao <zhaoguohan@kylinos.cn>
> 
> The receive loop adds cqe->res to the size_t recv_len without checking
> it. A negative result corrupts recv_len. A result of 0 means the peer
> closed early, and the loop then spins forever because recv_len never
> reaches data_len.
> 
> Fixes: 8d211285c6d4 ("test/vsock: io_uring rx/tx tests")
> Signed-off-by: Khan Zhao <zhaoguohan@kylinos.cn>

Acked-by: Arseniy Krasnov <avkrasnov@salutedevices.com>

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

