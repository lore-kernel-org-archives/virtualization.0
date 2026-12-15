Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=140.211.166.133
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797340029;
	b=Gg+qSE1gjQXwNLtDVF6OLqLIui+YdG2G4u7szHUJF9prpozWb6K8KjD9Bd7zcelET99c
	 cnLzu66rPp9+v+bASaSGxrIyVdkrzBjtMRksTCf5Vl1tGf5/KdIyJ+lIVY/yGLDgpQ45J
	 fY5RAviP5vVSKMMpoByZYYgT5o84rNnrNs0QtayM9/G1rSWH5I+3B8k6rvdF1NWGs2rqI
	 bJEB4mjwVPfR0Iy9m+wmMYyojAFPjul1QhK/K1Y6jc576LiYNM8dcDg/EiMYayILxS9up
	 G/7HanmZ/OXi7251ETdpoSGbL778yGHTBnxFgTSFwRIfVbCjn+Dwdv8ATOBk5cykNuA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797340029;
	h=Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Greylist:Received-SPF:Received:
	 Received:Received:Received:Received:Received:From:To:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-originating-ip:x-sender-location:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-DNSRBL:X-SPAM-SOURCE-CHECK:
	 X-MAIL;
	bh=9+lRRFcAD/A5Qqiqwno1cFfH5c5yWnz/y+XoRNWVOU4=;
	b=iIBeQ6Z0187c2uaGniyrlj/GolW9bW9olsFDlNFV6Dy/nhBo6BLDCI5QicPcSBshgIeO
	 M0o8Q/+sCbUh77xJ62PG63CEAdYCH6ybvR9/tTq1PaWHhcv01Q7if0OfpAM8Q64StmevB
	 8T2Rmd+C6AQ5We5U+MTntZpHUPBGcUEzr8sPpVJdfHJwALkDt90KRFDxBU8oEcrI3+kTz
	 2pLgDyumc0/LtEbVIHAAvpoZIiccnVDmvYgVVUBhdin3W99rHBu3UrA+GpId6Nm7s6vlM
	 Ddgpw0UJ6kRFVdkZAazVkRCtzC5Rqr8FaGwS5Bh35PSgdiSaYg0TTthvipat5qbLP5w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	arc=pass header.oldest-pass=0 smtp.remote-ip=140.211.166.133
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D11CF606A31D
	for <virtualization@lists.linux-foundation.org>; Tue, 15 Dec 2026 13:07:08 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
	by smtp2.osuosl.org (Postfix) with ESMTP id 535C540384
	for <virtualization@lists.linux-foundation.org>; Tue, 15 Dec 2026 13:07:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
X-Spam-Flag: NO
X-Spam-Score: 0.801
X-Spam-Level:
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XcdrM7W3wQHt for <virtualization@lists.linux-foundation.org>;
 Tue, 15 Dec 2026 13:07:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 4678140081
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=60.191.123.56
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797340026;
	b=LPwBRsqZWr9TD9wLeWYUltjLTNPRJ4PntocRw2H8ncV+xZrjrxV40Wzsce956pmKJOKv
	 G+PCjgKgaLD8z3nTWdaDyh2pRmIZllr7ZIgp5GRyO5n8yBTNQ6qVSRxwFkNTMJCa939t0
	 gWpxZuYxCzjZcaZbtZFehgqDJk+g+fTEIhiY0//8rSUOiEDL0feS5ygSmcfzBJFBHbnG8
	 ekZCD7z8dsaZelCNLxGAxIuXDAlVNIZGWYSOnlTj+l9a8gHjA0oogwhP0vz8bk3vbixrH
	 QWnaEfJADMAUNnq9V1uPzOR43LXqJf8qrV4AJrYvtIYfcxV0IRMRFguFuhrwJHrHykA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797340026;
	h=X-Greylist:Received-SPF:Received:Received:Received:Received:Received:
	 From:To:Subject:Thread-Topic:Thread-Index:Date:Message-ID:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-originating-ip:x-sender-location:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-DNSRBL:X-SPAM-SOURCE-CHECK:
	 X-MAIL;
	bh=9+lRRFcAD/A5Qqiqwno1cFfH5c5yWnz/y+XoRNWVOU4=;
	b=YNjmIDN4t1WXIjiGQxgK52qlvRH6bGfu9cRod5uax+6k20bRNgiveCsU2KNkOnw/CeVa
	 FmSNUid4obQNoAyr9fGe5tBsMBWUc6GEBUpfm/9MJk/eF97Eq/IhV6UlueyUju0SbQBT7
	 p1B5qBlkLsfH+ucgL8dKkkv/4fRTg30w3adbVd+vQIWFLm/SQtcrrmequariey1OjuvCj
	 t0T8jgDmTy5hPPrw2BCXaY5loVd6iybrio6cgwEI9UeVc9M0T2dMHhTTr+Xln1LYWgllp
	 Nl61lHA/LQZ5zKKOuKImD8httqs9NaRF7RUsY4g4fTQIFlYmkEjyPsdSyZtnhmi3qrw==
ARC-Authentication-Results: i=1; smtp2.osuosl.org; 
	dmarc=none header.from=h3c.com;
	arc=none smtp.remote-ip=60.191.123.56
X-Greylist: delayed 3287 seconds by postgrey-1.37 at util1.osuosl.org; Tue, 15 Dec 2026 13:07:06 UTC
Authentication-Results: smtp2.osuosl.org; dmarc=none (p=none dis=none) header.from=h3c.com
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=60.191.123.56; helo=h3cspam01-ex.h3c.com; envelope-from=yu.chen@h3c.com; receiver=<UNKNOWN> 
Received: from h3cspam01-ex.h3c.com (smtp.h3c.com [60.191.123.56])
	by smtp2.osuosl.org (Postfix) with ESMTPS id 4678140081
	for <virtualization@lists.linux-foundation.org>; Tue, 15 Dec 2026 13:07:04 +0000 (UTC)
Received: from h3cspam01-ex.h3c.com (localhost [127.0.0.2] (may be forged))
	by h3cspam01-ex.h3c.com with ESMTP id 6BFCCb4g083299
	for <virtualization@lists.linux-foundation.org>; Tue, 15 Dec 2026 20:12:37 +0800 (+08)
	(envelope-from yu.chen@h3c.com)
Received: from mail.maildlp.com ([172.25.15.155])
	by h3cspam01-ex.h3c.com with ESMTP id 6BFCC3cW081200
	for <virtualization@lists.linux-foundation.org>; Tue, 15 Dec 2026 20:12:03 +0800 (+08)
	(envelope-from yu.chen@h3c.com)
Received: from DAG6EX13-BJD.srv.huawei-3com.com (unknown [10.153.34.15])
	by mail.maildlp.com (Postfix) with ESMTP id DFDA120091FC
	for <virtualization@lists.linux-foundation.org>; Tue, 15 Dec 2026 20:17:01 +0800 (CST)
Received: from DAG6EX10-BJD.srv.huawei-3com.com (10.153.34.12) by
 DAG6EX13-BJD.srv.huawei-3com.com (10.153.34.15) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.1258.27; Tue, 15 Dec 2026 20:11:54 +0800
Received: from DAG6EX10-BJD.srv.huawei-3com.com ([fe80::ade6:b219:16f8:9aa8])
 by DAG6EX10-BJD.srv.huawei-3com.com ([fe80::ade6:b219:16f8:9aa8%6]) with mapi
 id 15.02.1258.027; Tue, 15 Dec 2026 20:11:48 +0800
From: Yuchen <yu.chen@h3c.com>
To: "virtualization@lists.linux-foundation.org"
	<virtualization@lists.linux-foundation.org>
Subject: unsubscribe
Thread-Topic: unsubscribe
Thread-Index: Ad2MjXSUoF7jvQ1HTqmxzAFnBg5SLA==
Date: Tue, 15 Dec 2026 12:11:48 +0000
Message-ID: <8864e1738dad4260a65f7c8d14971e81@h3c.com>
Accept-Language: zh-CN, en-UM, en-US
Content-Language: zh-CN
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-sender-location: DAG2
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-DNSRBL: 
X-SPAM-SOURCE-CHECK: pass
X-MAIL:h3cspam01-ex.h3c.com 6BFCCb4g083299

dW5zdWJzY3JpYmUNCi0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0t
LS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0t
LS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0NCuacrOmCruS7tuWPiuWFtumZhOS7tuWQ
q+acieaWsOWNjuS4iembhuWboueahOS/neWvhuS/oeaBr++8jOS7hemZkOS6juWPkemAgee7meS4
iumdouWcsOWdgOS4reWIl+WHuueahOS4quS6uuaIlue+pOe7hOOAgg0K56aB5q2i5Lu75L2V5YW2
5LuW5Lq65Lul5Lu75L2V5b2i5byP5L2/55So77yI5YyF5ous5L2G5LiN6ZmQ5LqO5YWo6YOo5oiW
6YOo5YiG5Zyw5rOE6Zyy44CB5aSN5Yi244CB5oiW5pWj5Y+R77yJ5pys6YKu5Lu25Lit55qE5L+h
5oGv44CCDQrlpoLmnpzmgqjplJnmlLbkuobmnKzpgq7ku7bvvIzor7fmgqjnq4vljbPnlLXor53m
iJbpgq7ku7bpgJrnn6Xlj5Hku7bkurrlubbliKDpmaTmnKzpgq7ku7bvvIENClRoaXMgZS1tYWls
IGFuZCBpdHMgYXR0YWNobWVudHMgY29udGFpbiBjb25maWRlbnRpYWwgaW5mb3JtYXRpb24gZnJv
bSBOZXcgSDNDLCB3aGljaCBpcyBpbnRlbmRlZCBvbmx5IGZvciB0aGUgcGVyc29uIG9yIGVudGl0
eSB3aG9zZSBhZGRyZXNzIGlzIGxpc3RlZCBhYm92ZS4NCkFueSB1c2Ugb2YgdGhlIGluZm9ybWF0
aW9uIGNvbnRhaW5lZCBoZXJlaW4gaW4gYW55IHdheSAoaW5jbHVkaW5nLCBidXQgbm90IGxpbWl0
ZWQgdG8sIHRvdGFsIG9yIHBhcnRpYWwgZGlzY2xvc3VyZSwgcmVwcm9kdWN0aW9uLCBvciBkaXNz
ZW1pbmF0aW9uKSBieSBwZXJzb25zIG90aGVyIHRoYW4gdGhlIGludGVuZGVkIHJlY2lwaWVudChz
KSBpcyBwcm9oaWJpdGVkLg0KSWYgeW91IHJlY2VpdmUgdGhpcyBlLW1haWwgaW4gZXJyb3IsIHBs
ZWFzZSBub3RpZnkgdGhlIHNlbmRlciBieSBwaG9uZSBvciBlbWFpbCBpbW1lZGlhdGVseSBhbmQg
ZGVsZXRlIGl0IQ0K
