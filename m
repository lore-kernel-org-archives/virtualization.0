Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.181.183.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797594042;
	b=5p4+bQn10koeCIaaOkwSIl2mNw/H092VLH+QfvYhssaGDR2WgQ3qnT23mHlhN63pjM1t
	 omwhHtiGEbfRpSPxYZtsD/zHmYDXoEq5+Uit4tDQAon0/CcnK3Ebk8aVRHtukcFapVlJx
	 zVgRbYVenme6fW78g2iD/BnKD3BA9QXL8FMmEJjyGMIH18eXnmDGxQcPYbA+A+i5DosXD
	 lip/U4h6EoR/+gvKGMA675wI+TrHGZM9Egr21e3tu00f6/rqWnnn2lgHE27gM9DLTN3AL
	 S4KZQGJ3tm0j88Pcwh5Fs2aku3QtnnwDXbak6OCCtyGR+FmlCef4ei5lbfwY7aB7b6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797594042;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:Content-Language:To:CC:
	 References:From:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Originating-IP:X-ClientProxiedBy:X-KSMG-AntiPhishing:
	 X-KSMG-AntiSpam-Auth:X-KSMG-AntiSpam-Envelope-From:
	 X-KSMG-AntiSpam-Info:X-KSMG-AntiSpam-Interceptor-Info:
	 X-KSMG-AntiSpam-Lua-Profiles:X-KSMG-AntiSpam-Method:
	 X-KSMG-AntiSpam-Rate:X-KSMG-AntiSpam-Status:X-KSMG-AntiSpam-Version:
	 X-KSMG-AntiVirus:X-KSMG-AntiVirus-Status:X-KSMG-KATA-Status:
	 X-KSMG-LinksScanning:X-KSMG-Message-Action:X-KSMG-Rule-ID;
	bh=17qNdT959N5O3e8M1jQgWNnAMFRM4sJAr+x/+Sa7e64=;
	b=TkbKt+E6P1JhJw2eUg+bX35Z80znkwJMvTB1ppYcCPBMqPdGRbOTCewkFYOLSkawG6Sz
	 JmxN8fDh0J8noi/1buz9t6b/pwOdXIVKw4vnl0BH00XkZDzFU5Mqw+LvAORlrcDJ6yYGN
	 RwjVqMuaCbAa3EBixyRN0kiU3Zi2igZjnuih18+YluRa31vr/sabG+js1Uwqd6EsQvYTf
	 vH6i++u2OgAEP40zLJqI/yrXto3pBEU1TqmOMERzy99+Cug9JHNtp8TS5Zmp78TnmZVVa
	 09NwYpAuEdKD+WMqPo98esaHDSUOMbwbLEc9jUFUnsFqNz1BfVtf+svjF2PPxKej90w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=salutedevices.com;
	spf=pass smtp.mailfrom=salutedevices.com;
	dkim=pass header.d=salutedevices.com header.i=@salutedevices.com header.a=rsa-sha256 header.s=post header.b=IGevYfqp;
	arc=none smtp.remote-ip=95.181.183.35
Received: from mx5.sberdevices.ru (mx5.sberdevices.ru [95.181.183.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BB2B606A32D
	for <virtualization@lists.linux.dev>; Fri, 18 Dec 2026 11:40:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BB2B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=salutedevices.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=salutedevices.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=salutedevices.com header.i=@salutedevices.com header.a=rsa-sha256 header.s=post header.b=IGevYfqp
Received: from p-antispam-ksmg-gc-msk01.sberdevices.ru (localhost [127.0.0.1])
	by mx5.sberdevices.ru (Postfix) with ESMTP id F3145240011;
	Fri, 18 Dec 2026 14:40:09 +0300 (MSK)
DKIM-Filter: OpenDKIM Filter v2.11.0 mx5.sberdevices.ru F3145240011
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=salutedevices.com;
	s=post; t=1797594009;
	bh=17qNdT959N5O3e8M1jQgWNnAMFRM4sJAr+x/+Sa7e64=;
	h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type:From;
	b=IGevYfqpAgFqRGPij1+sD5N4jYAjmxDWiocm1vyGxFW5Or1X+HaXRQ3nAjkBdpKXo
	 bIgFoYHECmhbj1J83Vq9KbVqXbV9YHjp/4KhasqR8awQu7jdUGREHf2D2QkE4tUQmw
	 GWiGpXNg//C4mtM9X9TzqbmZ+thFpzx/eIUIRbcPYfv7fm3Tv3VoZLMZTgfbPWAjQn
	 R+F1/0Gz1rMNaLQAvTc24jMpELIMij2Jq+koAuYbIjm4LRIjotfydLjcoYKZiPQMAs
	 uWs28AvkAb2JzNLnQK7j6xW3y4xFimdIHzGTU6Tgm6Pv3uMPoySEB7xHkJs19OcCqG
	 FgBQMU9jmudig==
Received: from smtp.sberdevices.ru (p-exch-cas-s-m2.sberdevices.ru [172.16.210.3])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(Client CN "*.sberdevices.ru", Issuer "Russian Trusted Sub CA" (not verified))
	by mx5.sberdevices.ru (Postfix) with ESMTPS;
	Fri, 18 Dec 2026 14:40:09 +0300 (MSK)
Message-ID: <b8ca7abd-c7f3-4d9f-8446-f65392d11795@salutedevices.com>
Date: Fri, 18 Dec 2026 14:40:07 +0300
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
Subject: Re: [PATCH net 3/3] vsock/test: close accepted socket in
 vsock_io_uring_server()
Content-Language: ru
To: <zhaoguohan@kylinos.cn>, <sgarzare@redhat.com>, <bobbyeshleman@meta.com>
CC: <virtualization@lists.linux.dev>, <netdev@vger.kernel.org>
References: <20261214061241.84361-1-zhaoguohan@kylinos.cn>
 <20261214061241.84361-4-zhaoguohan@kylinos.cn>
From: Arseniy Krasnov <avkrasnov@salutedevices.com>
In-Reply-To: <20261214061241.84361-4-zhaoguohan@kylinos.cn>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: p-exch-cas-s-m2.sberdevices.ru (172.16.210.3) To
 p-exch-cas-s-m2.sberdevices.ru (172.16.210.3)
X-KSMG-AntiPhishing: NotDetected
X-KSMG-AntiSpam-Auth: dkim=none
X-KSMG-AntiSpam-Envelope-From: avkrasnov@salutedevices.com
X-KSMG-AntiSpam-Info: LuaCore: 139 0.3.139 774ac3deb691ec43dc651ed21a61d7679e3f8555, {diag_burst_silent}, {Tracking_from_domain_doesnt_match_to}, salutedevices.com:7.1.1;d41d8cd98f00b204e9800998ecf8427e.com:7.1.1;smtp.sberdevices.ru:5.0.1,7.1.1;127.0.0.199:7.1.2, {Tracking_test_seen_ips_negative}, {Tracking_test_seen_urls_domains_negative}, FromAlignment: s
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



12/14/26 09:12, zhaoguohan@kylinos.cn :
> From: Khan Zhao <zhaoguohan@kylinos.cn>
> 
> vsock_io_uring_server() never closes the socket it accepts, so each
> call leaks one fd. The function runs once per entry in test_data_array.
> 
> Fixes: 8d211285c6d4 ("test/vsock: io_uring rx/tx tests")
> Signed-off-by: Khan Zhao <zhaoguohan@kylinos.cn>

Acked-by: Arseniy Krasnov <avkrasnov@salutedevices.com>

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

